import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../domain/models/named.dart';
import '../../../domain/models/place.dart';
import '../../../domain/models/property_filters.dart';
import '../../extensions/property_text.dart';
import '../common/app_popover.dart';
import '../common/choice.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/select_field.dart';

/// Searchable list of every place in a city, grouped by type.
class PlacePicker extends ConsumerStatefulWidget {
  const PlacePicker({super.key, required this.cityId, required this.value, required this.onChosen});

  final String cityId;
  final String? value;

  /// Called with null for "anywhere in the city".
  final ValueChanged<String?> onChosen;

  @override
  ConsumerState<PlacePicker> createState() => _PlacePickerState();
}

/// List row. A null place means it's a group header.
typedef _Row = ({String text, Place? place});

class _PlacePickerState extends ConsumerState<PlacePicker> {
  String _query = '';

  List<_Row> _buildRows(CityMap map) {
    final l10n = context.localization;
    final query = _query.trim().toLowerCase();
    bool matches(Named name) =>
        name.nameEn.toLowerCase().contains(query) || name.nameTh.contains(query);

    final rows = <_Row>[];
    String? heading;
    for (final place in map.places) {
      if (!matches(place.name)) continue;
      final group = switch (place.kind) {
        PlaceKind.district => l10n.districts,
        PlaceKind.line || PlaceKind.station => context.nameOf(place.line!),
        PlaceKind.mall => l10n.shopping_centers,
        PlaceKind.building => l10n.buildings,
      };
      if (group != heading) rows.add((text: heading = group, place: null));
      rows.add((text: l10n.placeLabel(place), place: place));
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final map = ref.watch(cityMapProvider(widget.cityId)).value;
    final city = ref.watch(cityProvider(widget.cityId)).value;
    if (map == null || city == null) return const Skeleton(height: kFieldHeight);

    final rows = _buildRows(map);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(s8),
          child: TextField(
            autofocus: true,
            style: context.bodyText,
            decoration: InputDecoration(
              hintText: map.hasTrains ? l10n.place_example : l10n.place_example_no_trains,
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        if (_query.isEmpty)
          OptionTile(
            label: l10n.anywhere(context.cityName(city)),
            isChosen: widget.value == null,
            onTap: () => widget.onChosen(null),
          ),
        if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.all(s16),
            child: Text(l10n.no_place, style: context.bodyText.muted),
          )
        else
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: s8),
              itemCount: rows.length,
              itemBuilder: (context, index) {
                final (:text, :place) = rows[index];
                if (place == null) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(s16, s12, s16, s4),
                    child: Text(text, style: context.smallText.muted),
                  );
                }
                return OptionTile(
                  label: text,
                  isChosen: place.id == widget.value,
                  onTap: () => widget.onChosen(place.id),
                );
              },
            ),
          ),
      ],
    );
  }
}

/// Form field that opens a [PlacePicker].
class PlaceField extends ConsumerWidget {
  const PlaceField({
    super.key,
    required this.filters,
    required this.onChanged,
    this.isInFrame = false,
  });

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  /// Draws the label inside the field, as in the filter bar.
  final bool isInFrame;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final place = map?.placeOf(filters.near);
    final hint = (map?.hasTrains ?? true) ? l10n.place_example : l10n.place_example_no_trains;
    final chosen = place == null ? null : l10n.placeLabel(place);

    return AppPopover(
      width: isInFrame ? 360 : null,
      padding: EdgeInsets.zero,
      anchorBuilder: (context, toggle) => isInFrame
          ? FieldButton(
              caption: l10n.place,
              text: chosen ?? (city == null ? l10n.any : l10n.anywhere(context.cityName(city))),
              isUsed: place != null,
              onTap: toggle,
            )
          : FieldButton(text: chosen ?? hint, isHint: chosen == null, onTap: toggle),
      panelBuilder: (context, close) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: PlacePicker(
              cityId: filters.cityId,
              value: filters.near,
              onChosen: (id) {
                close();
                onChanged(filters.copyWith(near: id, stops: 0));
              },
            ),
          ),
          if (isInFrame && place?.kind == PlaceKind.station) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(s16),
              child: StopsChoice(filters: filters, onChanged: onChanged),
            ),
          ],
        ],
      ),
    );
  }
}

/// Max number of train stops from the station.
class StopsChoice extends StatelessWidget {
  const StopsChoice({super.key, required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    return SelectField<int>(
      label: l10n.commute,
      options: [
        for (final stops in PropertyFilters.stopChoices)
          (value: stops, label: l10n.stops_option(stops)),
      ],
      value: filters.stops,
      onChanged: (stops) => onChanged(filters.copyWith(stops: stops)),
    );
  }
}

/// Quick links to popular places.
class PlaceLinks extends StatelessWidget {
  const PlaceLinks({super.key, required this.label, required this.options, required this.onChosen});

  final String label;
  final List<Option<String>> options;
  final ValueChanged<String> onChosen;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: s20,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(label, style: context.smallText.muted),
        for (final option in options)
          TextLink(
            option.label,
            isUnderlined: true,
            style: context.smallText,
            onTap: () => onChosen(option.value),
          ),
      ],
    );
  }
}
