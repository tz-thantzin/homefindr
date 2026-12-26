import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../property/compare_tray.dart';
import 'site_footer.dart';
import 'site_header.dart';

/// The header, one page and the footer, which stays at the bottom of a short page.
class SiteScaffold extends ConsumerStatefulWidget {
  const SiteScaffold({
    super.key,
    required this.slivers,
    this.cityId,
    this.bottomBar,
    this.floatingButton,
  });

  final List<Widget> slivers;

  /// The city that the page is about. The menu keeps the last one where there is none.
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
  void didUpdateWidget(SiteScaffold old) {
    super.didUpdateWidget(old);
    if (old.cityId != widget.cityId) _rememberCity();
  }

  void _rememberCity() {
    final cityId = widget.cityId;
    if (cityId == null) return;
    // Nothing may change while the page is being built.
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

/// What floats over a page: a button in the middle, and the homes to compare.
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
