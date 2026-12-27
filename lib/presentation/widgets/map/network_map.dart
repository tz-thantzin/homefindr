import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../domain/models/place.dart';
import '../common/pressable.dart';
import 'network_labels.dart';
import 'network_painter.dart';
import 'network_view.dart';

/// Transit map with pan and zoom.
///
/// Hidden from screen readers. The station list and slider next to it do the same job.
class NetworkMap extends StatefulWidget {
  const NetworkMap({
    super.key,
    required this.map,
    required this.stations,
    required this.reached,
    required this.origin,
    required this.isClose,
    required this.onLook,
    required this.onChoose,
  });

  final CityMap map;
  final List<NetworkStation> stations;

  /// Reachable stations and how many stops away they are.
  final Map<String, int> reached;
  final String origin;

  /// Whether to zoom in on the reachable area or show the whole network.
  final bool isClose;
  final ValueChanged<bool> onLook;
  final ValueChanged<String> onChoose;

  @override
  State<NetworkMap> createState() => _NetworkMapState();
}

class _NetworkMapState extends State<NetworkMap> with TickerProviderStateMixin {
  /// Max height on desktop. On smaller screens the width decides.
  static const double _maxHeight = 608;

  /// Zoom per wheel tick, and the most that a single event may scroll.
  static const double _wheelSensitivity = 0.014;
  static const double _maxWheelDelta = 25;

  late final AnimationController _moveController = AnimationController(
    vsync: this,
    duration: kMotionTravel,
    value: 1,
  );
  late final AnimationController _reachController = AnimationController(
    vsync: this,
    duration: ReachChange.durationFor(0),
    value: 1,
  );
  late final AnimationController _labelController = AnimationController(
    vsync: this,
    duration: kMotionSettle,
    value: 1,
  );

  late NetworkLayout _layout = NetworkLayout.of(widget.map);
  late NetworkView _homeView = _computeHomeView();
  late NetworkView _startView = _homeView;

  /// Set while the user has panned or zoomed. Cleared when a new selection moves the map.
  NetworkView? _userView;
  Map<String, int> _previousReached = const {};

  NetworkLabels? _labels;
  Object? _labelsKey;

  /// Network point under the fingers and the zoom level when the gesture started.
  Offset _focalPoint = Offset.zero;
  double _startZoom = 1;
  bool _isDragging = false;

  /// Where the map is, or where it's animating to.
  NetworkView get _target => _userView ?? _homeView;

  /// What's on screen right now, mid-animation included.
  NetworkView get _view =>
      _userView ??
      NetworkView.lerp(_startView, _homeView, kMotionCurve.transform(_moveController.value));

  NetworkView _computeHomeView() =>
      widget.isClose ? NetworkView.around(_layout, widget.reached.keys) : NetworkView.whole;

  @override
  void didUpdateWidget(NetworkMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.map != widget.map) _layout = NetworkLayout.of(widget.map);

    if (!mapEquals(oldWidget.reached, widget.reached)) {
      _previousReached = oldWidget.reached;
      final farthest = widget.reached.values.fold(0, math.max);
      _reachController
        ..duration = ReachChange.durationFor(farthest)
        ..value = 1;
      if (!context.prefersReducedMotion) _reachController.forward(from: 0);
    }
    final home = _computeHomeView();
    if (home != _homeView) _animateTo(home);
  }

  @override
  void dispose() {
    _moveController.dispose();
    _reachController.dispose();
    _labelController.dispose();
    _labels?.dispose();
    super.dispose();
  }

  /// Labels are hidden during the animation and fade back in at the end.
  void _animateTo(NetworkView home) {
    _startView = _view;
    _homeView = home;
    _userView = null;
    if (context.prefersReducedMotion) {
      _moveController.value = 1;
      return;
    }
    _labelController.value = 0;
    _moveController.forward(from: 0).then((_) {
      if (mounted) _labelController.forward();
    });
  }

  void _setUserView(NetworkView view) => setState(() {
    _userView = view;
    _labelController.value = 1;
  });

  void _zoomBy(double factor, Offset at) {
    final view = _view;
    _setUserView(
      NetworkView.holding(_layout, closeness: view.zoom * factor, held: view.toNetwork(at), at: at),
    );
  }

  /// Trackpad pinches arrive as scale events, Ctrl + wheel as scroll events. Plain scrolling is
  /// left to the page.
  void _onPointerSignal(PointerSignalEvent event, DrawingFit fit) {
    final factor = switch (event) {
      PointerScaleEvent(:final scale) => scale,
      PointerScrollEvent(:final scrollDelta) when HardwareKeyboard.instance.isControlPressed =>
        math.exp(-scrollDelta.dy.clamp(-_maxWheelDelta, _maxWheelDelta) * _wheelSensitivity),
      _ => null,
    };
    if (factor == null) return;
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (_) => _zoomBy(factor, fit.toDrawing(event.localPosition)),
    );
  }

  /// Also called when a finger is added or lifted, which keeps the map from jumping.
  void _onScaleStart(ScaleStartDetails details, DrawingFit fit) {
    final view = _view;
    setState(() => _isDragging = true);
    _focalPoint = view.toNetwork(fit.toDrawing(details.localFocalPoint));
    _startZoom = view.zoom;
  }

  void _onScaleUpdate(ScaleUpdateDetails details, DrawingFit fit) => _setUserView(
    NetworkView.holding(
      _layout,
      closeness: _startZoom * details.scale,
      held: _focalPoint,
      at: fit.toDrawing(details.localFocalPoint),
    ),
  );

  void _toggleZoom() {
    final isWhole = _target.isWhole;
    // After a manual zoom the parent's state may already match, so nothing would rebuild. Animate
    // back ourselves.
    if (_userView != null && widget.isClose == isWhole) setState(() => _animateTo(_homeView));
    widget.onLook(isWhole);
  }

  /// Cached, since the labels only depend on the zoom, the selection and the text style.
  NetworkLabels _labelsFor(NetworkView view) {
    final style = context.bodyText;
    final isAtHome = view.zoom == _homeView.zoom;
    final left = isAtHome ? _homeView.corner.dx * view.zoom : 0.0;
    final key = (
      _layout,
      view.zoom,
      left,
      widget.stations,
      widget.reached,
      widget.origin,
      style.fontFamily,
      context.isMobile,
      MediaQuery.textScalerOf(context),
    );
    if (key == _labelsKey && _labels != null) return _labels!;
    _labels?.dispose();
    _labelsKey = key;
    return _labels = NetworkLabels.place(
      layout: _layout,
      zoom: view.zoom,
      stations: widget.stations,
      reached: widget.reached,
      origin: widget.origin,
      style: style,
      isCompact: context.isMobile,
      // Keep labels within the initial view. After manual zooming, within the whole network.
      bounds: (left: left, right: left + _layout.size.width * (isAtHome ? 1 : view.zoom)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = width / _layout.size.aspectRatio;
              final size = Size(width, context.isDesktop ? math.min(height, _maxHeight) : height);
              final fit = DrawingFit(_layout, size);
              return Listener(
                onPointerSignal: (event) => _onPointerSignal(event, fit),
                child: GestureDetector(
                  // One-finger vertical drags still scroll the page. Its recognizer wins on a
                  // smaller distance.
                  onScaleStart: (details) => _onScaleStart(details, fit),
                  onScaleUpdate: (details) => _onScaleUpdate(details, fit),
                  onScaleEnd: (_) => setState(() => _isDragging = false),
                  // Stations are too small to hit reliably, so pick the nearest one.
                  onTapUp: (details) => widget.onChoose(
                    _layout.nearestTo(_view.toNetwork(fit.toDrawing(details.localPosition))),
                  ),
                  child: SizedBox.fromSize(
                    size: size,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([
                        _moveController,
                        _reachController,
                        _labelController,
                      ]),
                      builder: _buildMap,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: _ZoomButton(
            label: _target.isWhole
                ? context.localization.commute_closer
                : context.localization.commute_whole,
            onTap: _toggleZoom,
          ),
        ),
      ],
    );
  }

  Widget _buildMap(BuildContext context, Widget? child) {
    final view = _view;
    final isMoving = _userView == null && _moveController.isAnimating;
    return MouseRegion(
      cursor: _isDragging
          ? SystemMouseCursors.grabbing
          : (_target.isWhole ? SystemMouseCursors.click : SystemMouseCursors.grab),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: NetworkPainter(
            map: widget.map,
            layout: _layout,
            view: view,
            stations: widget.stations,
            reach: ReachChange(
              from: _previousReached,
              to: widget.reached,
              elapsed: _reachController.value * _reachController.duration!.inMilliseconds,
            ),
            origin: widget.origin,
            labels: isMoving ? null : _labelsFor(view),
            labelOpacity: _labelController.value,
          ),
        ),
      ),
    );
  }
}

class _ZoomButton extends StatelessWidget {
  const _ZoomButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionQuick,
        constraints: const BoxConstraints(minHeight: kTouchTarget),
        padding: const EdgeInsets.symmetric(horizontal: s16, vertical: s10),
        decoration: BoxDecoration(
          color: isHovered ? kNavyRaised : kNavy,
          borderRadius: BorderRadius.circular(kRadiusControl),
          border: Border.all(color: kOutline),
        ),
        child: Text(label, style: context.smallStrongText.onNavy),
      ),
    );
  }
}
