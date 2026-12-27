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

/// Search results for Rent and Buy. Filters live in the URL, so searches can be shared and the back
/// button works.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, required this.filters, this.isLanding = false});

  final PropertyFilters filters;

  /// Whether this is a readable landing URL rather than a query string.
  final bool isLanding;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  static const double _mapWidth = 400;

  /// Below desktop, the map replaces the list.
  bool _showsMap = false;

  /// Last validated filters. Keeps the current results up while the next search is checked.
  PropertyFilters? _validFilters;

  void _search(PropertyFilters filters) => context.go(RoutePath.searchFor(filters));

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(knownFiltersProvider(widget.filters));
    // Fall back to the raw URL filters until the city has loaded.
    final filters = result.value ?? widget.filters;
    _validFilters = result.value ?? _validFilters;

    // Unknown place in a landing URL. Without this we'd list the whole city under the wrong address.
    if (widget.isLanding && result.hasValue && filters.near != widget.filters.near) {
      return const PageNotFound();
    }
    if (result.hasError && !result.isLoading) {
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
    if (_showsMap && !context.isDesktop) {
      return _FullScreenMap(
        filters: filters,
        isLanding: widget.isLanding,
        onChanged: _search,
        onClose: () => setState(() => _showsMap = false),
      );
    }

    final bar = FilterBar(filters: filters, onChanged: _search);
    final results = SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: s20),
      sliver: switch (_validFilters) {
        null => const _LoadingCards(),
        final validFilters => _Results(filters: validFilters, onChanged: _search),
      },
    );
    return SiteScaffold(
      cityId: filters.cityId,
      floatingButton: context.isDesktop
          ? null
          : _ViewToggle(
              label: context.localization.show_map,
              onTap: () => setState(() => _showsMap = true),
            ),
      slivers: [
        SliverToBoxAdapter(
          child: SearchHeading(filters: filters, isLanding: widget.isLanding),
        ),
        // Pinning the bar on a phone would leave too little room for results.
        if (context.isMobile) SliverToBoxAdapter(child: bar) else PinnedHeaderSliver(child: bar),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: context.gutter),
          sliver: context.isDesktop
              ? SliverWithSidebar(
                  sidebarWidth: _mapWidth,
                  gap: s24,
                  stickyTop: s20,
                  sidebar: _MapSidebar(filters: filters, onChanged: _search),
                  sliver: results,
                )
              : results,
        ),
        if (widget.isLanding) SliverToBoxAdapter(child: NarrowerSearches(filters: filters)),
      ],
    );
  }
}

/// Replaces the result list below desktop.
class _FullScreenMap extends StatelessWidget {
  const _FullScreenMap({
    required this.filters,
    required this.isLanding,
    required this.onChanged,
    required this.onClose,
  });

  final PropertyFilters filters;
  final bool isLanding;
  final ValueChanged<PropertyFilters> onChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              SiteHeader(cityId: filters.cityId),
              SearchHeading(filters: filters, isLanding: isLanding),
              FilterBar(filters: filters, onChanged: onChanged),
              Expanded(
                child: _SearchMap(filters: filters, onChanged: onChanged),
              ),
            ],
          ),
          FloatingLayer(
            button: _ViewToggle(label: context.localization.show_list, onTap: onClose),
          ),
        ],
      ),
    );
  }
}

class _MapSidebar extends StatelessWidget {
  const _MapSidebar({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: s20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(kRadiusControl),
        child: SizedBox(
          height: (context.screenHeight - 300).clamp(320, 720),
          child: _SearchMap(filters: filters, onChanged: onChanged),
        ),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.label, required this.onTap});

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

class _SearchMap extends ConsumerStatefulWidget {
  const _SearchMap({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  ConsumerState<_SearchMap> createState() => _SearchMapState();
}

class _SearchMapState extends ConsumerState<_SearchMap> {
  /// Keeps the old pins on the map until the new ones load.
  Map<String, BuildingMatch> _matches = const {};

  @override
  Widget build(BuildContext context) {
    final _SearchMap(:filters, :onChanged) = widget;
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
  final GlideController _glideController = GlideController();

  /// Keeps the old results until the new ones load, so cards can animate to their new position.
  SearchResults? _lastResults;

  static String _orderOf(SearchResults results) =>
      results.properties.map((property) => property.id).join(' ');

  void _updateResults(SearchResults next) {
    final lastResults = _lastResults;
    if (lastResults != null && _orderOf(lastResults) != _orderOf(next)) {
      _glideController.noteOrderChange();
    }
    _lastResults = next;
  }

  @override
  Widget build(BuildContext context) {
    final _Results(:filters, :onChanged) = widget;
    final provider = searchResultsProvider(filters);
    final results = ref.watch(provider);
    if (results.value case final next?) _updateResults(next);

    final lastResults = _lastResults;
    if (results.hasError && !results.isLoading) {
      return SliverToBoxAdapter(
        child: Notice.failure(context, onRetry: () => ref.invalidate(provider)),
      );
    }
    if (lastResults == null) return const _LoadingCards();

    final (:properties, :hasMore, :isLoadingMore) = lastResults;
    if (properties.isEmpty) {
      return results.hasValue
          ? SliverToBoxAdapter(
              child: _EmptyResults(filters: filters, onChanged: onChanged),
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
          controller: _glideController,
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

/// Syncs the hover highlight between a card and its map pin.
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
          // List items have no height constraint, but the card stretches its columns.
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

/// Empty state that suggests a change that would actually return results.
class _EmptyResults extends ConsumerWidget {
  const _EmptyResults({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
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
              ? l10n.empty_title
              : l10n.empty_under(money(filters.maxPrice!)),
          advice: lowestPrice == null ? l10n.empty_advice : l10n.empty_lowest(money(lowestPrice)),
          actions: [
            if (budget != null)
              AppButton(
                label: l10n.raise_budget(money(budget)),
                onPressed: () => onChanged(filters.copyWith(maxPrice: budget)),
              ),
            if (stops != null)
              AppButton(
                label: l10n.widen_stops(stops),
                onPressed: () => onChanged(filters.copyWith(stops: stops)),
              ),
            if (budget == null && stops == null)
              AppButton(
                label: l10n.empty_action,
                onPressed: () => onChanged(filters.cleared().copyWith(stops: 0)),
              ),
          ],
        );
      },
    );
  }
}
