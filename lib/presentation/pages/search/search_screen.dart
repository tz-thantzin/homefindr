import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/highlight_provider.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/building.dart';
import '../../../domain/models/property_filters.dart';
import '../../view_models/search_view_model.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/async_view.dart';
import '../../widgets/common/glide.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/pressable.dart';
import '../../widgets/common/sliver_with_sidebar.dart';
import '../../widgets/layout/site_header.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/map/results_map.dart';
import '../../widgets/page_not_found.dart';
import '../../widgets/property/property_card.dart';
import '../../widgets/search/filter_bar.dart';
import '../../widgets/search/narrower_searches.dart';

/// Rent and Buy. The address holds the filters, so every search can be shared or gone back to.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, required this.filters, this.isLanding = false});

  final PropertyFilters filters;

  /// Whether the address says in words what is searched for.
  final bool isLanding;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  static const double _mapWidth = 400;

  /// Below a desktop the map takes the place of the list.
  bool _showsMap = false;

  /// What the homes on the page were found with. They stay until the next search is known.
  PropertyFilters? _known;

  void _go(PropertyFilters filters) => context.go(RoutePath.searchFor(filters));

  @override
  Widget build(BuildContext context) {
    final known = ref.watch(knownFiltersProvider(widget.filters));
    // Until the city is known the page shows what the address asked for.
    final filters = known.value ?? widget.filters;
    _known = known.value ?? _known;
    // An unknown place would show every home of the city under a wrong address.
    if (widget.isLanding && known.hasValue && filters.near != widget.filters.near) {
      return const PageNotFound();
    }
    final heading = SearchHeading(filters: filters, isLanding: widget.isLanding);
    final bar = FilterBar(filters: filters, onChanged: _go);

    if (known.hasError && !known.isLoading) {
      return SiteScaffold(
        slivers: [
          SliverToBoxAdapter(
            child: Gutter(
              child: Notice.failure(
                context,
                onRetry: () => ref
                  ..invalidate(citiesProvider)
                  ..invalidate(cityMapProvider(filters.cityId)),
              ),
            ),
          ),
        ],
      );
    }

    if (!context.isDesktop && _showsMap) {
      return Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                SiteHeader(cityId: filters.cityId),
                heading,
                bar,
                Expanded(
                  child: _Map(filters: filters, onChanged: _go),
                ),
              ],
            ),
            FloatingLayer(
              button: _ViewSwitch(
                label: context.localization.show_list,
                onTap: () => setState(() => _showsMap = false),
              ),
            ),
          ],
        ),
      );
    }

    final results = SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: s20),
      sliver: switch (_known) {
        null => const _LoadingCards(),
        final known => _Results(filters: known, onChanged: _go),
      },
    );
    return SiteScaffold(
      cityId: filters.cityId,
      floatingButton: context.isDesktop
          ? null
          : _ViewSwitch(
              label: context.localization.show_map,
              onTap: () => setState(() => _showsMap = true),
            ),
      slivers: [
        SliverToBoxAdapter(child: heading),
        // On a phone the bar would leave too little room for the homes.
        if (context.isMobile) SliverToBoxAdapter(child: bar) else PinnedHeaderSliver(child: bar),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: context.gutter),
          sliver: context.isDesktop
              ? SliverWithSidebar(
                  sidebarWidth: _mapWidth,
                  gap: s24,
                  stickyTop: s20,
                  sliver: results,
                  sidebar: Padding(
                    padding: const EdgeInsets.symmetric(vertical: s20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(kRadiusControl),
                      child: SizedBox(
                        height: (context.screenHeight - 300).clamp(320, 720),
                        child: _Map(filters: filters, onChanged: _go),
                      ),
                    ),
                  ),
                )
              : results,
        ),
        if (widget.isLanding) SliverToBoxAdapter(child: NarrowerSearches(filters: filters)),
      ],
    );
  }
}

class _ViewSwitch extends StatelessWidget {
  const _ViewSwitch({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      focusRadius: s28,
      builder: (context, isHovered) => Container(
        padding: const EdgeInsets.symmetric(horizontal: s28, vertical: s14),
        decoration: BoxDecoration(
          color: isHovered ? kNavyRaised : kNavy,
          borderRadius: BorderRadius.circular(s28),
        ),
        child: Text(label, style: context.strongText.onNavy),
      ),
    );
  }
}

class _Map extends ConsumerStatefulWidget {
  const _Map({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  ConsumerState<_Map> createState() => _MapState();
}

class _MapState extends ConsumerState<_Map> {
  /// The prices stay until the next search has its answer.
  Map<String, BuildingMatch> _matches = const {};

  @override
  Widget build(BuildContext context) {
    final _Map(:filters, :onChanged) = widget;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    if (city == null || map == null) return const ColoredBox(color: kMapLand);

    _matches = ref.watch(buildingMatchesProvider(filters)).value ?? _matches;
    return ResultsMap(
      map: map,
      city: city,
      matches: _matches,
      placeId: filters.near,
      onChoose: (building) => onChanged(filters.copyWith(near: building, stops: 0)),
    );
  }
}

class _Results extends ConsumerStatefulWidget {
  const _Results({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  ConsumerState<_Results> createState() => _ResultsState();
}

class _ResultsState extends ConsumerState<_Results> {
  final GlideController _glide = GlideController();

  /// The homes stay until the next search has its answer, and then glide to their new places.
  SearchResults? _shown;

  static String _orderOf(SearchResults results) =>
      results.properties.map((property) => property.id).join(' ');

  void _show(SearchResults next) {
    final shown = _shown;
    if (shown != null && _orderOf(shown) != _orderOf(next)) _glide.noteOrderChange();
    _shown = next;
  }

  @override
  Widget build(BuildContext context) {
    final _Results(:filters, :onChanged) = widget;
    final provider = searchResultsProvider(filters);
    final results = ref.watch(provider);
    if (results.value case final next?) _show(next);

    final shown = _shown;
    if (results.hasError && !results.isLoading) {
      return SliverToBoxAdapter(
        child: Notice.failure(context, onRetry: () => ref.invalidate(provider)),
      );
    }
    if (shown == null) return const _LoadingCards();

    final (:properties, :hasMore, :isLoadingMore) = shown;
    if (properties.isEmpty) {
      return results.hasValue
          ? SliverToBoxAdapter(
              child: _NoHomes(filters: filters, onChanged: onChanged),
            )
          : const _LoadingCards();
    }
    final isBusy = isLoadingMore || !results.hasValue;
    return SliverList.separated(
      itemCount: properties.length + (hasMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: s16),
      itemBuilder: (context, index) {
        if (index == properties.length) {
          return Align(
            alignment: Alignment.centerLeft,
            child: AppButton(
              label: isBusy ? context.localization.updating : context.localization.next_homes,
              isWide: context.isMobile,
              onPressed: isBusy ? null : ref.read(provider.notifier).loadMore,
            ),
          );
        }
        final property = properties[index];
        return Glide(
          key: ValueKey(property.id),
          controller: _glide,
          id: property.id,
          child: _ResultCard(
            buildingId: property.building.id,
            child: PropertyCard(
              property: property,
              layout: context.isMobile ? PropertyCardLayout.tall : PropertyCardLayout.wide,
            ),
          ),
        );
      },
    );
  }
}

/// A home and its price on the map light up together.
class _ResultCard extends ConsumerWidget {
  const _ResultCard({required this.buildingId, required this.child});

  final String buildingId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHighlighted = ref.watch(highlightedBuildingProvider.select((id) => id == buildingId));
    final highlight = ref.read(highlightedBuildingProvider.notifier);
    return MouseRegion(
      onEnter: (_) => highlight.show(buildingId),
      onExit: (_) => highlight.hide(buildingId),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (hasFocus) =>
            hasFocus ? highlight.show(buildingId) : highlight.hide(buildingId),
        child: AnimatedContainer(
          duration: kMotionQuick,
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kRadiusControl),
            border: Border.all(color: isHighlighted ? kBronze : kTransparent, width: s2),
          ),
          // A list gives its cards no height, so each takes it from what is in it.
          child: IntrinsicHeight(child: child),
        ),
      ),
    );
  }
}

class _LoadingCards extends StatelessWidget {
  const _LoadingCards();

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: 4,
      separatorBuilder: (_, _) => const SizedBox(height: s16),
      itemBuilder: (_, _) => Skeleton(height: context.isMobile ? 480 : 270),
    );
  }
}

/// Says what would work, not only what did not.
class _NoHomes extends ConsumerWidget {
  const _NoHomes({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    return AsyncView(
      value: ref.watch(wayOutProvider(filters)),
      onRetry: () => ref.invalidate(wayOutProvider(filters)),
      placeholder: const Skeleton(height: 200),
      builder: (wayOut) {
        final (:lowestPrice, :budget, :stops) = wayOut;
        String money(int amount) => formatMoney(amount, city!.currency);
        return Notice(
          title: lowestPrice == null
              ? words.empty_title
              : words.empty_under(money(filters.maxPrice!)),
          advice: lowestPrice == null ? words.empty_advice : words.empty_lowest(money(lowestPrice)),
          actions: [
            if (budget != null)
              AppButton(
                label: words.raise_budget(money(budget)),
                onPressed: () => onChanged(filters.copyWith(maxPrice: budget)),
              ),
            if (stops != null)
              AppButton(
                label: words.widen_stops(stops),
                onPressed: () => onChanged(filters.copyWith(stops: stops)),
              ),
            if (budget == null && stops == null)
              AppButton(
                label: words.empty_action,
                onPressed: () => onChanged(filters.cleared().copyWith(stops: 0)),
              ),
          ],
        );
      },
    );
  }
}
