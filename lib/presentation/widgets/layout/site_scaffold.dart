import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../common/page_parts.dart';
import '../property/compare_tray.dart';
import 'site_footer.dart';
import 'site_header.dart';

/// Page shell with header, footer and floating overlays. The footer sticks to the bottom of short
/// pages.
class SiteScaffold extends ConsumerStatefulWidget {
  const SiteScaffold({
    super.key,
    required this.slivers,
    this.cityId,
    this.bottomBar,
    this.floatingButton,
  });

  /// Stands in for a details page while [results] load, and offers a retry if one of them fails.
  factory SiteScaffold.pending(
    BuildContext context, {
    required List<AsyncValue<Object?>> results,
    required VoidCallback onRetry,
    double skeletonHeight = 480,
  }) {
    final hasFailed = results.any((result) => result.hasError && !result.isLoading);
    return SiteScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: Gutter(
            vertical: s48,
            child: hasFailed
                ? Notice.failure(context, onRetry: onRetry)
                : Skeleton(height: skeletonHeight, radius: kRadiusSheet),
          ),
        ),
      ],
    );
  }

  final List<Widget> slivers;

  /// City this page belongs to. Pages without one show the last visited city in the menu.
  final String? cityId;
  final Widget? bottomBar;
  final Widget? floatingButton;

  @override
  ConsumerState<SiteScaffold> createState() => _SiteScaffoldState();
}

class _SiteScaffoldState extends ConsumerState<SiteScaffold> {
  @override
  void initState() {
    super.initState();
    _rememberCity();
  }

  @override
  void didUpdateWidget(SiteScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cityId != widget.cityId) _rememberCity();
  }

  void _rememberCity() {
    final cityId = widget.cityId;
    if (cityId == null) return;
    // Providers can't be modified during build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(lastCityProvider.notifier).remember(cityId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final String cityId = widget.cityId ?? ref.watch(lastCityProvider);
    return Scaffold(
      bottomNavigationBar: widget.bottomBar,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: SiteHeader(cityId: cityId)),
              ...widget.slivers,
              SliverFillRemaining(
                hasScrollBody: false,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SiteFooter(cityId: cityId),
                ),
              ),
            ],
          ),
          FloatingLayer(button: widget.floatingButton),
        ],
      ),
    );
  }
}

/// Floating overlays: an optional button and the compare tray.
class FloatingLayer extends StatelessWidget {
  const FloatingLayer({super.key, this.button});

  final Widget? button;

  @override
  Widget build(BuildContext context) {
    final button = this.button;
    return Positioned.fill(
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (button != null)
              Padding(
                padding: const EdgeInsets.only(bottom: s20),
                child: PointerInterceptor(child: button),
              ),
            Align(
              alignment: context.isMobile ? Alignment.bottomCenter : Alignment.bottomRight,
              child: PointerInterceptor(child: const CompareTray()),
            ),
          ],
        ),
      ),
    );
  }
}
