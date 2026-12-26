import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../../core/constants/constant_motion.dart';
import '../../../core/extensions/context_ex.dart';

/// Knows where each [Glide] was before their order changed.
class GlideController {
  final Map<String, RenderGlide> _shown = {};
  Map<String, Offset>? _before;

  /// To be called when a new order is about to be built, while the old one is still on the screen.
  void noteOrderChange() {
    _before = {
      for (final MapEntry(key: id, value: glide) in _shown.entries)
        if (glide.attached && glide.hasSize) id: glide.shownAt,
    };
    // What a scroll brings into view later has not changed its place.
    SchedulerBinding.instance.addPostFrameCallback((_) => _before = null);
  }
}

/// Travels from its old place in a list to its new one, so that the eye can follow a new order.
///
/// Something that was not in the list before fades in where it stands.
class Glide extends StatefulWidget {
  const Glide({super.key, required this.controller, required this.id, required this.child});

  final GlideController controller;
  final String id;
  final Widget child;

  @override
  State<Glide> createState() => _GlideState();
}

class _GlideState extends State<Glide> with SingleTickerProviderStateMixin {
  late final AnimationController _travel = AnimationController(
    vsync: this,
    duration: kMotionTravel,
    value: 1,
  );
  late final Animation<double> _progress = CurvedAnimation(parent: _travel, curve: kMotionCurve);
  late final Animation<double> _scale = Tween(begin: 0.96, end: 1.0).animate(_progress);

  Map<String, Offset>? _answered;
  Offset? _from;

  bool get _isNew => _from == null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  @override
  void didUpdateWidget(Glide old) {
    super.didUpdateWidget(old);
    _follow();
  }

  void _follow() {
    final before = widget.controller._before;
    if (before == null || before == _answered) return;
    _answered = before;
    _from = before[widget.id];
    if (!context.prefersReducedMotion) _travel.forward(from: 0);
  }

  @override
  void dispose() {
    _travel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const still = AlwaysStoppedAnimation(1.0);
    return _GlideBox(
      controller: widget.controller,
      id: widget.id,
      from: _from,
      progress: _progress,
      child: FadeTransition(
        opacity: _isNew ? _progress : still,
        child: ScaleTransition(scale: _isNew ? _scale : still, child: widget.child),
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

/// Draws its child on the way between two places. Where the child counts as being never changes.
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

  /// Where on the screen it was before. Null when it was not there.
  Offset? from;

  /// From further away than a screen, a card would cross faster than the eye can follow.
  double screenHeight;

  String _id;
  set id(String value) {
    if (value == _id) return;
    _forget();
    _id = value;
    _controller._shown[value] = this;
  }

  /// Where the eye sees it, which is on its way while it travels.
  Offset get shownAt => localToGlobal(_shift);

  Offset get _shift {
    final from = this.from;
    if (from == null || _progress.isCompleted) return Offset.zero;
    final way = globalToLocal(from);
    return Offset(way.dx, way.dy.clamp(-screenHeight, screenHeight)) * (1 - _progress.value);
  }

  void _forget() {
    if (_controller._shown[_id] == this) _controller._shown.remove(_id);
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _controller._shown[_id] = this;
    _progress.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _progress.removeListener(markNeedsPaint);
    _forget();
    super.detach();
  }

  @override
  void paint(PaintingContext context, Offset offset) => super.paint(context, offset + _shift);
}
