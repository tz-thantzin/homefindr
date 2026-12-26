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

/// The trains of a city on navy, to drag with one finger and to pinch with two.
///
/// For the eye and the pointer. The list and the slider beside it do the same for everyone else.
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

  /// How many stops away each station within reach is.
  final Map<String, int> reached;
  final String origin;

  /// Whether the part within reach fills the drawing, or the whole network does.
  final bool isClose;
  final ValueChanged<bool> onLook;
  final ValueChanged<String> onChoose;

  @override
  State<NetworkMap> createState() => _NetworkMapState();
}

class _NetworkMapState extends State<NetworkMap> with TickerProviderStateMixin {
  /// Only beside the controls. On its own the map is as tall as its width allows.
  static const double _tallest = 608;

  /// How much closer one step of a wheel goes, and the largest step it may take.
  static const double _wheelStep = 0.014;
  static const double _longestStep = 25;

  late final AnimationController _travel = AnimationController(
    vsync: this,
    duration: kMotionTravel,
    value: 1,
  );
  late final AnimationController _spread = AnimationController(
    vsync: this,
    duration: ReachChange.durationFor(0),
    value: 1,
  );
  late final AnimationController _naming = AnimationController(
    vsync: this,
    duration: kMotionSettle,
    value: 1,
  );

  late NetworkLayout _layout = NetworkLayout.of(widget.map);
  late NetworkView _home = _findHome();
  late NetworkView _from = _home;

  /// Where someone went by hand. It counts until a choice moves the map somewhere else.
  NetworkView? _byHand;
  Map<String, int> _reachedBefore = const {};

  NetworkLabels? _labels;
  Object? _labelsKey;

  /// What the fingers took hold of, and how close the map was then.
  Offset _held = Offset.zero;
  double _heldZoom = 1;
  bool _isDragging = false;

  /// Where the map is, or is on its way to.
  NetworkView get _target => _byHand ?? _home;

  /// Where the map is right now.
  NetworkView get _view =>
      _byHand ?? NetworkView.lerp(_from, _home, kMotionCurve.transform(_travel.value));

  NetworkView _findHome() =>
      widget.isClose ? NetworkView.around(_layout, widget.reached.keys) : NetworkView.whole;

  @override
  void didUpdateWidget(NetworkMap old) {
    super.didUpdateWidget(old);
    if (old.map != widget.map) _layout = NetworkLayout.of(widget.map);

    if (!mapEquals(old.reached, widget.reached)) {
      _reachedBefore = old.reached;
      final farthest = widget.reached.values.fold(0, math.max);
      _spread
        ..duration = ReachChange.durationFor(farthest)
        ..value = 1;
      if (!context.prefersReducedMotion) _spread.forward(from: 0);
    }
    final home = _findHome();
    if (home != _home) _travelTo(home);
  }

  @override
  void dispose() {
    _travel.dispose();
    _spread.dispose();
    _naming.dispose();
    _labels?.dispose();
    super.dispose();
  }

  /// Names would jump about on the way, so they come back once the map has arrived.
  void _travelTo(NetworkView home) {
    _from = _view;
    _home = home;
    _byHand = null;
    if (context.prefersReducedMotion) {
      _travel.value = 1;
      return;
    }
    _naming.value = 0;
    _travel.forward(from: 0).then((_) {
      if (mounted) _naming.forward();
    });
  }

  void _moveByHand(NetworkView view) => setState(() {
    _byHand = view;
    _naming.value = 1;
  });

  void _zoomBy(double factor, Offset at) {
    final view = _view;
    _moveByHand(
      NetworkView.holding(_layout, closeness: view.zoom * factor, held: view.toNetwork(at), at: at),
    );
  }

  /// A pinch on a trackpad arrives as a scale, and Control with a wheel as a scroll. A scroll on its
  /// own is one of the page.
  void _onSignal(PointerSignalEvent event, DrawingFit fit) {
    final factor = switch (event) {
      PointerScaleEvent(:final scale) => scale,
      PointerScrollEvent(:final scrollDelta) when HardwareKeyboard.instance.isControlPressed =>
        math.exp(-scrollDelta.dy.clamp(-_longestStep, _longestStep) * _wheelStep),
      _ => null,
    };
    if (factor == null) return;
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (_) => _zoomBy(factor, fit.toDrawing(event.localPosition)),
    );
  }

  /// Called again whenever a finger comes or goes, so that the map never jumps to the others.
  void _takeHold(ScaleStartDetails details, DrawingFit fit) {
    final view = _view;
    setState(() => _isDragging = true);
    _held = view.toNetwork(fit.toDrawing(details.localFocalPoint));
    _heldZoom = view.zoom;
  }

  void _drag(ScaleUpdateDetails details, DrawingFit fit) => _moveByHand(
    NetworkView.holding(
      _layout,
      closeness: _heldZoom * details.scale,
      held: _held,
      at: fit.toDrawing(details.localFocalPoint),
    ),
  );

  void _toggleLook() {
    final isWhole = _target.isWhole;
    // By hand the map may already be where this leads, and then nothing outside it changes.
    if (_byHand != null && widget.isClose == isWhole) setState(() => _travelTo(_home));
    widget.onLook(isWhole);
  }

  /// The names only change with the zoom and with what is within reach.
  NetworkLabels _labelsFor(NetworkView view) {
    final style = context.bodyText;
    final isAtHome = view.zoom == _home.zoom;
    final left = isAtHome ? _home.corner.dx * view.zoom : 0.0;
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
      // Names keep inside the view that a choice opens with. By hand, inside the network.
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
              final size = Size(width, context.isDesktop ? math.min(height, _tallest) : height);
              final fit = DrawingFit(_layout, size);
              return Listener(
                onPointerSignal: (event) => _onSignal(event, fit),
                child: GestureDetector(
                  // Up and down with one finger still scrolls the page, which asks for less.
                  onScaleStart: (details) => _takeHold(details, fit),
                  onScaleUpdate: (details) => _drag(details, fit),
                  onScaleEnd: (_) => setState(() => _isDragging = false),
                  // Stations are too small for a finger, so a press takes the nearest one.
                  onTapUp: (details) => widget.onChoose(
                    _layout.nearestTo(_view.toNetwork(fit.toDrawing(details.localPosition))),
                  ),
                  child: SizedBox.fromSize(
                    size: size,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([_travel, _spread, _naming]),
                      builder: (context, _) => _buildDrawing(),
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
          child: _LookButton(
            label: _target.isWhole
                ? context.localization.commute_closer
                : context.localization.commute_whole,
            onTap: _toggleLook,
          ),
        ),
      ],
    );
  }

  Widget _buildDrawing() {
    final view = _view;
    final isTravelling = _byHand == null && _travel.isAnimating;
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
              from: _reachedBefore,
              to: widget.reached,
              elapsed: _spread.value * _spread.duration!.inMilliseconds,
            ),
            origin: widget.origin,
            labels: isTravelling ? null : _labelsFor(view),
            labelOpacity: _naming.value,
          ),
        ),
      ),
    );
  }
}

class _LookButton extends StatelessWidget {
  const _LookButton({required this.label, required this.onTap});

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
