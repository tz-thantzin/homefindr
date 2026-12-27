import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';

/// Anchors a dropdown panel to a control. Closes on Escape or a tap outside.
class AppPopover extends StatefulWidget {
  const AppPopover({
    super.key,
    required this.anchorBuilder,
    required this.panelBuilder,
    this.width,
    this.maxHeight = 420,
    this.padding = const EdgeInsets.all(s16),
  });

  final Widget Function(BuildContext context, VoidCallback toggle) anchorBuilder;
  final Widget Function(BuildContext context, VoidCallback close) panelBuilder;

  /// Defaults to the width of the anchor.
  final double? width;
  final double maxHeight;
  final EdgeInsets padding;

  @override
  State<AppPopover> createState() => _AppPopoverState();
}

class _AppPopoverState extends State<AppPopover> {
  static const double _gap = s8;
  static const double _margin = s8;

  final OverlayPortalController _portal = OverlayPortalController();
  final LayerLink _link = LayerLink();

  void _toggle() => setState(_portal.toggle);

  void _close() {
    if (_portal.isShowing) setState(_portal.hide);
  }

  Widget _buildPanel(BuildContext context) {
    final box = this.context.findRenderObject()! as RenderBox;
    final screen = MediaQuery.sizeOf(context);
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    final width = math.min(widget.width ?? anchor.width, screen.width - _margin * 2);
    // Aligned to the anchor's leading edge, shifted back if it would run off screen.
    final overflow = math.max(0.0, anchor.left + width + _margin - screen.width);
    final below = screen.height - anchor.bottom - _gap - _margin;
    final above = anchor.top - _gap - _margin;
    final opensUp = below < 220 && above > below;
    final height = math.min(widget.maxHeight, math.max(opensUp ? above : below, 160.0));

    return Positioned(
      width: width,
      child: CompositedTransformFollower(
        link: _link,
        showWhenUnlinked: false,
        targetAnchor: opensUp ? Alignment.topLeft : Alignment.bottomLeft,
        followerAnchor: opensUp ? Alignment.bottomLeft : Alignment.topLeft,
        offset: Offset(-overflow, opensUp ? -_gap : _gap),
        child: TapRegion(
          groupId: this,
          onTapOutside: (_) => _close(),
          child: CallbackShortcuts(
            bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
            child: FocusScope(
              autofocus: true,
              // Without this, the map underneath swallows clicks on the panel.
              child: PointerInterceptor(
                child: Container(
                  constraints: BoxConstraints(maxHeight: height),
                  decoration: BoxDecoration(
                    color: kPaper,
                    borderRadius: BorderRadius.circular(kRadiusControl),
                    border: Border.all(color: kOutline),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Material(
                    type: MaterialType.transparency,
                    child: Padding(
                      padding: widget.padding,
                      child: widget.panelBuilder(context, _close),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      groupId: this,
      child: CompositedTransformTarget(
        link: _link,
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: _buildPanel,
          child: widget.anchorBuilder(context, _toggle),
        ),
      ),
    );
  }
}
