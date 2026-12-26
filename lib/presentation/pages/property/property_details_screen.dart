import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/building.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../../extensions/enquiry.dart';
import '../../extensions/property_text.dart';
import '../../view_models/property_view_model.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/breadcrumbs.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/pressable.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/common/sliver_with_sidebar.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/page_not_found.dart';
import '../../widgets/property/building_elevation.dart';
import '../../widgets/property/fact_panel.dart';
import '../../widgets/property/loan_calculator.dart';
import '../../widgets/property/photo_mosaic.dart';
import '../../widgets/property/price_panel.dart';
import '../../widgets/property/property_badges.dart';
import '../../widgets/property/property_card.dart';

/// Everything about one home. A home that is gone keeps its page and says so.
class PropertyDetailsScreen extends ConsumerStatefulWidget {
  const PropertyDetailsScreen({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends ConsumerState<PropertyDetailsScreen> {
  static const double _panelWidth = 368;

  final GlobalKey _loan = GlobalKey();

  void _showLoan() => Scrollable.ensureVisible(
    _loan.currentContext!,
    alignment: 0.1,
    duration: context.prefersReducedMotion ? Duration.zero : kMotionTravel,
    curve: kMotionCurve,
  );

  @override
  Widget build(BuildContext context) {
    final slug = widget.slug;
    final result = ref.watch(propertyProvider(slug));
    if (result.hasValue && result.value == null) return const PageNotFound();

    final property = result.value;
    final cityResult = property == null ? null : ref.watch(cityProvider(property.building.cityId));
    final city = cityResult?.value;

    if (property == null || city == null) {
      final hasFailed = [result, ?cityResult].any((value) => value.hasError && !value.isLoading);
      return SiteScaffold(
        slivers: [
          SliverToBoxAdapter(
            child: Gutter(
              vertical: s48,
              child: hasFailed
                  ? Notice.failure(
                      context,
                      onRetry: () => ref
                        ..invalidate(propertyProvider(slug))
                        ..invalidate(citiesProvider),
                    )
                  : const Skeleton(height: 480, radius: kRadiusSheet),
            ),
          ),
        ],
      );
    }

    final isGone = property.goneReason(DateTime.now()) != null;
    final lineId = property.lineId;
    final words = context.localization;
    final panel = PricePanel(property: property, city: city, onChangeLoan: _showLoan);
    final about = SliverToBoxAdapter(
      child: _About(property: property, city: city, panel: panel, loanKey: _loan),
    );
    return SiteScaffold(
      cityId: city.id,
      bottomBar: context.isDesktop || isGone
          ? null
          : PriceBar(
              price: formatMoney(property.price, city.currency),
              period: property.isRent ? words.a_month : null,
              leading: lineId == null || context.isMobile && context.screenWidth < 360
                  ? null
                  : LineButton(
                      lineId: lineId,
                      label: context.isMobile ? '' : words.chat_on_line,
                      about: words.line_about(context.nameOf(property.building)),
                    ),
              onEnquire: () => enquireAboutProperty(property, context.languageCode),
            ),
      slivers: [
        SliverToBoxAdapter(
          child: _Path(property: property, city: city),
        ),
        SliverToBoxAdapter(child: PhotoMosaic(photos: property.photos)),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(context.gutter, s28, context.gutter, s56),
          sliver: context.isDesktop
              ? SliverWithSidebar(
                  sidebarWidth: _panelWidth,
                  gap: s40,
                  stickyTop: s24,
                  sidebar: panel,
                  sliver: about,
                )
              : about,
        ),
        SliverToBoxAdapter(child: _SimilarHomes(slug: slug)),
      ],
    );
  }
}

class _Path extends StatelessWidget {
  const _Path({required this.property, required this.city});

  final Property property;
  final City city;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final building = property.building;
    final everything = PropertyFilters(cityId: city.id, deal: property.deal);
    return Breadcrumbs(
      steps: [
        (label: context.cityName(city), onTap: () => context.go(RoutePath.home(city.id))),
        (
          label: property.isRent ? words.nav_rent : words.nav_buy,
          onTap: () => context.go(RoutePath.searchFor(everything)),
        ),
        (
          label: words.nameAround(building, city),
          onTap: () =>
              context.go(RoutePath.searchFor(everything.copyWith(near: placeAround(building)))),
        ),
      ],
      current: context.nameOf(building),
    );
  }
}

class _About extends StatelessWidget {
  const _About({
    required this.property,
    required this.city,
    required this.panel,
    required this.loanKey,
  });

  final Property property;
  final City city;

  /// Stands beside this on a desktop, and in it on anything smaller.
  final Widget panel;
  final GlobalKey loanKey;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final loan = property.goneReason(DateTime.now()) == null ? words.loanFor(property, city) : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(context.nameOf(property.building), style: context.displayText),
        ),
        const SizedBox(height: s6),
        Text(words.leadOf(property, city), style: context.titleText.muted),
        const SizedBox(height: s28),
        if (!context.isDesktop) ...[panel, const SizedBox(height: s32)],
        FactPanel(facts: words.factsOf(property)),
        const SizedBox(height: s48),
        _Surroundings(property: property),
        if (loan != null) ...[
          const SizedBox(height: s48),
          LoanCalculator(key: loanKey, loan: loan, currency: city.currency),
        ],
        const SizedBox(height: s32),
        TextLink(
          words.something_wrong,
          isUnderlined: true,
          style: context.bodyText,
          onTap: () => reportProperty(property, context.languageCode),
        ),
      ],
    );
  }
}

/// The building with a light in the right floor, and what is around it.
class _Surroundings extends ConsumerWidget {
  const _Surroundings({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Building(:cityId, :position, :shoppingCenter, :metresToShoppingCenter) =
        property.building;
    final map = ref.watch(cityMapProvider(cityId)).value;
    final inside = _InBuilding(property: property);
    final around = NearbyPlaces(
      stations: map == null ? const [] : nearestStations(map, position),
      shoppingCenter: shoppingCenter == null || metresToShoppingCenter == null
          ? null
          : (name: shoppingCenter, metres: metresToShoppingCenter),
    );

    if (context.isMobile) return Column(spacing: s40, children: [inside, around]);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s40,
      children: [
        Expanded(child: inside),
        Expanded(child: around),
      ],
    );
  }
}

class _InBuilding extends StatelessWidget {
  const _InBuilding({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final building = property.building;
    final floor = property.floor;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s24,
      children: [
        SizedBox(
          width: 108,
          height: 240,
          child: Align(
            alignment: Alignment.topCenter,
            child: BuildingElevation(building: building, currentFloor: floor),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(words.in_building),
              const SizedBox(height: s8),
              if (floor != null)
                Text(
                  words.above_floors(floor - 1, building.floors - floor),
                  style: context.bodyText,
                ),
              if (building.facilities.isNotEmpty) ...[
                const SizedBox(height: s8),
                Text(
                  building.facilities.map(words.facility).join(', '),
                  style: context.bodyText.muted,
                ),
              ],
              const SizedBox(height: s20),
              AppButton(
                label: words.see_building(context.nameOf(building)),
                look: ButtonLook.outline,
                onPressed: () => context.go(RoutePath.building(building.id, floor: floor)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SimilarHomes extends ConsumerWidget {
  const _SimilarHomes({required this.slug});

  static const double _cardWidth = 288;

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homes = ref.watch(similarPropertiesProvider(slug)).value ?? const [];
    if (homes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: s48),
        Gutter(child: SectionTitle(context.localization.similar_homes)),
        const SizedBox(height: s20),
        SwipeRow(
          itemWidth: _cardWidth,
          children: [
            for (final home in homes) PropertyCard(key: ValueKey(home.id), property: home),
          ],
        ),
        const SizedBox(height: s56),
      ],
    );
  }
}
