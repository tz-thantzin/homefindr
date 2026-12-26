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

/// Every place of a city under its heading, with a field to narrow the list.
class PlacePicker extends ConsumerStatefulWidget {
  const PlacePicker({super.key, required this.cityId, required this.value, required this.onChosen});

  final String cityId;
  final String? value;

  /// Null means anywhere in the city.
  final ValueChanged<String?> onChosen;

  @override
  ConsumerState<PlacePicker> createState() => _PlacePickerState();
}

/// A line of the list. Without a place it is a heading.
typedef _Row = ({String text, Place? place});

class _PlacePickerState extends ConsumerState<PlacePicker> {
  String _typed = '';

  List<_Row> _rowsOf(CityMap map) {
    final words = context.localization;
    final wanted = _typed.trim().toLowerCase();
    bool matches(Named name) =>
        name.nameEn.toLowerCase().contains(wanted) || name.nameTh.contains(wanted);

    final rows = <_Row>[];
    String? heading;
    for (final place in map.places) {
      if (!matches(place.name)) continue;
      final group = switch (place.kind) {
        PlaceKind.district => words.districts,
        PlaceKind.line || PlaceKind.station => context.nameOf(place.line!),
        PlaceKind.mall => words.shopping_centers,
        PlaceKind.building => words.buildings,
      };
      if (group != heading) rows.add((text: heading = group, place: null));
      rows.add((text: words.placeLabel(place), place: place));
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final map = ref.watch(cityMapProvider(widget.cityId)).value;
    final city = ref.watch(cityProvider(widget.cityId)).value;
    if (map == null || city == null) return const Skeleton(height: kFieldHeight);

    final rows = _rowsOf(map);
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
              hintText: map.hasTrains ? words.place_example : words.place_example_no_trains,
            ),
            onChanged: (typed) => setState(() => _typed = typed),
          ),
        ),
        if (_typed.isEmpty)
          OptionTile(
            label: words.anywhere(context.cityName(city)),
            isChosen: widget.value == null,
            onTap: () => widget.onChosen(null),
          ),
        if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.all(s16),
            child: Text(words.no_place, style: context.bodyText.muted),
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

/// A field that opens the [PlacePicker] under it.
class PlaceField extends ConsumerWidget {
  const PlaceField({
    super.key,
    required this.filters,
    required this.onChanged,
    this.isInFrame = false,
  });

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  /// Names the field inside its own frame, as the bar above the results does.
  final bool isInFrame;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final place = map?.placeOf(filters.near);
    final hint = (map?.hasTrains ?? true) ? words.place_example : words.place_example_no_trains;
    final chosen = place == null ? null : words.placeLabel(place);

    return AppPopover(
      width: isInFrame ? 360 : null,
      padding: EdgeInsets.zero,
      anchorBuilder: (context, toggle) => isInFrame
          ? FieldButton(
              caption: words.place,
              text: chosen ?? (city == null ? words.any : words.anywhere(context.cityName(city))),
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

/// How far from the station a home may be, in stops of the train.
class StopsChoice extends StatelessWidget {
  const StopsChoice({super.key, required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final ValueChanged<PropertyFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return SelectField<int>(
      label: words.commute,
      options: [
        for (final stops in PropertyFilters.stopChoices)
          (value: stops, label: words.stops_option(stops)),
      ],
      value: filters.stops,
      onChanged: (stops) => onChanged(filters.copyWith(stops: stops)),
    );
  }
}

/// Places to press instead of typing.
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
