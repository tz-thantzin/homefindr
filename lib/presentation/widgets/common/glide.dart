import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../../core/constants/constant_motion.dart';
import '../../../core/extensions/context_ex.dart';

/// Tracks the on-screen position of each [Glide] so reorders can be animated.
class GlideController {
  final Map<String, RenderGlide> _items = {};
  Map<String, Offset>? _previousPositions;

  /// Call right before a reordered list gets built, while the old one is still laid out.
  void noteOrderChange() {
    _previousPositions = {
      for (final MapEntry(key: id, value: glide) in _items.entries)
        if (glide.attached && glide.hasSize) id: glide.shownAt,
    };
    // Items that scroll into view later haven't moved, so forget the snapshot.
    SchedulerBinding.instance.addPostFrameCallback((_) => _previousPositions = null);
  }
}

/// Animates its child from its previous position in a list to the new one.
///
/// Items that weren't in the list before fade in instead.
class Glide extends StatefulWidget {
  const Glide({super.key, required this.controller, required this.id, required this.child});

  final GlideController controller;
  final String id;
  final Widget child;

  @override
  State<Glide> createState() => _GlideState();
}

class _GlideState extends State<Glide> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController = AnimationController(
    vsync: this,
    duration: kMotionTravel,
    value: 1,
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _animationController,
    curve: kMotionCurve,
  );
  late final Animation<double> _scale = Tween(begin: 0.96, end: 1.0).animate(_progress);

  Map<String, Offset>? _handledPositions;
  Offset? _from;

  bool get _isNew => _from == null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animateMove();
  }

  @override
  void didUpdateWidget(Glide oldWidget) {
    super.didUpdateWidget(oldWidget);
    _animateMove();
  }

  void _animateMove() {
    final positions = widget.controller._previousPositions;
    if (positions == null || positions == _handledPositions) return;
    _handledPositions = positions;
    _from = positions[widget.id];
    if (!context.prefersReducedMotion) _animationController.forward(from: 0);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _GlideBox(
      controller: widget.controller,
      id: widget.id,
      from: _from,
      progress: _progress,
      child: FadeTransition(
        opacity: _isNew ? _progress : kAlwaysCompleteAnimation,
        child: ScaleTransition(
          scale: _isNew ? _scale : kAlwaysCompleteAnimation,
          child: widget.child,
        ),
      ),
    );
  }
}

class _GlideBox extends SingleChildRenderObjectWidget {
  const _GlideBox({
    required this.controller,
    required this.id,
    required this.from,
    required this.progress,
    super.child,
  });

  final GlideController controller;
  final String id;
  final Offset? from;
  final Animation<double> progress;

  @override
  RenderGlide createRenderObject(BuildContext context) => RenderGlide(
    controller: controller,
    id: id,
    from: from,
    progress: progress,
    screenHeight: context.screenHeight,
  );

  @override
  void updateRenderObject(BuildContext context, RenderGlide renderObject) => renderObject
    ..id = id
    ..from = from
    ..screenHeight = context.screenHeight;
}

/// Paints the child with an offset while it animates. Layout and hit testing aren't affected.
class RenderGlide extends RenderProxyBox {
  RenderGlide({
    required GlideController controller,
    required String id,
    required this.from,
    required this.screenHeight,
    required Animation<double> progress,
  }) : _controller = controller,
       _id = id,
       _progress = progress;

  final GlideController _controller;
  final Animation<double> _progress;

  /// Previous global position. Null for new items.
  Offset? from;

  /// Caps the travel distance at one screen, or cards would fly past too fast to follow.
  double screenHeight;

  String _id;
  set id(String value) {
    if (value == _id) return;
    _unregister();
    _id = value;
    _controller._items[value] = this;
  }

  /// Current global position, including the animation offset.
  Offset get shownAt => localToGlobal(_paintOffset);

  Offset get _paintOffset {
    final from = this.from;
    if (from == null || _progress.isCompleted) return Offset.zero;
    final delta = globalToLocal(from);
    return Offset(delta.dx, delta.dy.clamp(-screenHeight, screenHeight)) * (1 - _progress.value);
  }

  void _unregister() {
    if (_controller._items[_id] == this) _controller._items.remove(_id);
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _controller._items[_id] = this;
    _progress.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _progress.removeListener(markNeedsPaint);
    _unregister();
    super.detach();
  }

  @override
  void paint(PaintingContext context, Offset offset) => super.paint(context, offset + _paintOffset);
}
