import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../view_models/home_view_model.dart';
import '../common/app_button.dart';
import '../common/choice.dart';
import '../common/page_parts.dart';
import '../common/select_field.dart';
import '../search/filter_fields.dart';
import '../search/place_picker.dart';

/// The promise of the site and the quickest way to a home.
class HomeSearchCard extends ConsumerWidget {
  const HomeSearchCard({super.key, required this.city});

  static const int _mostLinks = 5;

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final filters = ref.watch(homeSearchProvider(city.id));
    final change = ref.read(homeSearchProvider(city.id).notifier).change;
    final homes = ref.watch(buildingMatchesProvider(filters)).value?.totalHomes;
    final popular = ref.watch(popularPlacesProvider((cityId: city.id, deal: filters.deal))).value;

    final place = _Labelled(
      label: words.place,
      child: PlaceField(filters: filters, onChanged: change),
    );
    final bedrooms = SelectField<int?>(
      label: words.bedrooms,
      options: words.bedroomOptions,
      value: filters.bedrooms,
      onChanged: (count) => change(filters.copyWith(bedrooms: count)),
    );
    final budget = SelectField<int?>(
      label: words.budget,
      options: words.budgetOptions(filters, city),
      value: filters.maxPrice,
      onChanged: (price) => change(filters.copyWith(maxPrice: price)),
    );
    final button = AppButton(
      label: switch (homes) {
        null => words.updating,
        0 => words.show_nearby,
        final homes => words.show_results(homes),
      },
      look: ButtonLook.bronze,
      isWide: true,
      height: kFieldHeight,
      onPressed: () => context.go(RoutePath.searchFor(filters)),
    );

    return Panel(
      radius: kRadiusSheet,
      padding: EdgeInsets.all(context.isMobile ? s20 : s28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(words.home_headline(context.cityName(city)), style: context.displayText),
          ),
          const SizedBox(height: s6),
          Text(words.home_promise, style: context.bodyText.muted),
          const SizedBox(height: s20),
          SizedBox(
            width: context.isMobile ? double.infinity : 224,
            child: ChoiceBar<Deal>(
              options: words.dealOptions,
              value: filters.deal,
              onChanged: (deal) => change(filters.withDeal(deal)),
            ),
          ),
          const SizedBox(height: s16),
          if (context.isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: s12,
              children: [
                Expanded(flex: 20, child: place),
                Expanded(flex: 7, child: bedrooms),
                Expanded(flex: 8, child: budget),
                Expanded(flex: 9, child: button),
              ],
            )
          else ...[
            place,
            const SizedBox(height: s16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: s12,
              children: [
                Expanded(child: bedrooms),
                Expanded(child: budget),
                if (context.isTablet) Expanded(child: button),
              ],
            ),
            if (context.isMobile) ...[const SizedBox(height: s16), button],
          ],
          if (popular != null && popular.isNotEmpty) ...[
            const SizedBox(height: s12),
            PlaceLinks(
              label: popular.first.line == null ? words.popular_districts : words.popular_stations,
              options: [
                for (final place in popular.take(_mostLinks))
                  (value: place.id, label: context.nameOf(place.name)),
              ],
              onChosen: (id) =>
                  context.go(RoutePath.searchFor(filters.copyWith(near: id, stops: 0))),
            ),
          ],
        ],
      ),
    );
  }
}

class _Labelled extends StatelessWidget {
  const _Labelled({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: s6,
      children: [
        Text(label, style: context.smallStrongText),
        child,
      ],
    );
  }
}
