import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

enum SidebarSlot { content, sidebar }

/// A long sliver with a box beside it that stays in view while the sliver scrolls.
class SliverWithSidebar extends SlottedMultiChildRenderObjectWidget<SidebarSlot, RenderObject> {
  const SliverWithSidebar({
    super.key,
    required this.sliver,
    required this.sidebar,
    required this.sidebarWidth,
    required this.gap,
    this.stickyTop = 0,
  });

  final Widget sliver;
  final Widget sidebar;
  final double sidebarWidth;
  final double gap;

  /// The space above the sidebar once it sticks.
  final double stickyTop;

  @override
  Iterable<SidebarSlot> get slots => SidebarSlot.values;

  @override
  Widget childForSlot(SidebarSlot slot) => switch (slot) {
    SidebarSlot.content => sliver,
    SidebarSlot.sidebar => sidebar,
  };

  @override
  RenderSliverWithSidebar createRenderObject(BuildContext context) =>
      RenderSliverWithSidebar(sidebarWidth: sidebarWidth, gap: gap, stickyTop: stickyTop);

  @override
  void updateRenderObject(BuildContext context, RenderSliverWithSidebar renderObject) {
    renderObject
      ..sidebarWidth = sidebarWidth
      ..gap = gap
      ..stickyTop = stickyTop;
  }
}

class RenderSliverWithSidebar extends RenderSliver
    with SlottedContainerRenderObjectMixin<SidebarSlot, RenderObject>, RenderSliverHelpers {
  RenderSliverWithSidebar({
    required double sidebarWidth,
    required double gap,
    required double stickyTop,
  }) : _sidebarWidth = sidebarWidth,
       _gap = gap,
       _stickyTop = stickyTop;

  double get sidebarWidth => _sidebarWidth;
  double _sidebarWidth;
  set sidebarWidth(double value) {
    if (value == _sidebarWidth) return;
    _sidebarWidth = value;
    markNeedsLayout();
  }

  double get gap => _gap;
  double _gap;
  set gap(double value) {
    if (value == _gap) return;
    _gap = value;
    markNeedsLayout();
  }

  double get stickyTop => _stickyTop;
  double _stickyTop;
  set stickyTop(double value) {
    if (value == _stickyTop) return;
    _stickyTop = value;
    markNeedsLayout();
  }

  RenderSliver get _content => childForSlot(SidebarSlot.content)! as RenderSliver;
  RenderBox get _sidebar => childForSlot(SidebarSlot.sidebar)! as RenderBox;

  double _sidebarTop = 0;

  @override
  void setupParentData(RenderObject child) {
    if (child.parentData is! SliverPhysicalParentData) {
      child.parentData = SliverPhysicalParentData();
    }
  }

  @override
  void performLayout() {
    _content.layout(
      constraints.copyWith(crossAxisExtent: constraints.crossAxisExtent - sidebarWidth - gap),
      parentUsesSize: true,
    );
    final content = _content.geometry!;
    if (content.scrollOffsetCorrection != null) {
      geometry = content;
      return;
    }

    _sidebar.layout(BoxConstraints.tightFor(width: sidebarWidth), parentUsesSize: true);
    final height = _sidebar.size.height;
    final extent = math.max(content.scrollExtent, height);
    final offset = constraints.scrollOffset;
    // Follows the page until it sticks, and leaves together with the end of the content.
    _sidebarTop = math.min(
      math.max(-offset, constraints.overlap + stickyTop),
      extent - height - offset,
    );
    if (offset == 0 && constraints.overlap <= 0) _sidebarTop = 0;

    final sidebarPaint = calculatePaintOffset(constraints, from: 0, to: height);
    final paintExtent = math.max(content.paintExtent, sidebarPaint);
    geometry = SliverGeometry(
      scrollExtent: extent,
      paintExtent: paintExtent,
      maxPaintExtent: math.max(content.maxPaintExtent, height),
      cacheExtent: math.max(
        content.cacheExtent,
        calculateCacheOffset(constraints, from: 0, to: height),
      ),
      hasVisualOverflow: true,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!geometry!.visible) return;
    if (_content.geometry!.visible) context.paintChild(_content, offset);
    context.paintChild(_sidebar, offset + _sidebarOffset);
  }

  Offset get _sidebarOffset => Offset(constraints.crossAxisExtent - sidebarWidth, _sidebarTop);

  @override
  double childMainAxisPosition(RenderObject child) => child == _sidebar ? _sidebarTop : 0;

  @override
  double childCrossAxisPosition(RenderObject child) => child == _sidebar ? _sidebarOffset.dx : 0;

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) {
    if (child == _sidebar) transform.translateByDouble(_sidebarOffset.dx, _sidebarOffset.dy, 0, 1);
  }

  @override
  bool hitTestChildren(
    SliverHitTestResult result, {
    required double mainAxisPosition,
    required double crossAxisPosition,
  }) {
    if (crossAxisPosition >= _sidebarOffset.dx) {
      return hitTestBoxChild(
        BoxHitTestResult.wrap(result),
        _sidebar,
        mainAxisPosition: mainAxisPosition,
        crossAxisPosition: crossAxisPosition,
      );
    }
    return _content.hitTest(
      result,
      mainAxisPosition: mainAxisPosition,
      crossAxisPosition: crossAxisPosition,
    );
  }
}
