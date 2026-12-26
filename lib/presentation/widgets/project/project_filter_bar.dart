import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../domain/models/project_filters.dart';
import '../common/app_popover.dart';
import '../common/choice.dart';
import '../common/select_field.dart';

/// Which kind of home, and whether it is built already.
class ProjectFilterBar extends StatelessWidget {
  const ProjectFilterBar({super.key, required this.filters, required this.onChanged});

  static const double _fieldWidth = 240;

  final ProjectFilters filters;
  final ValueChanged<ProjectFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final fields = [
      _FilterField<String?>(
        caption: words.project_type,
        options: [
          (value: null, label: words.any),
          for (final kind in ProjectFilters.kinds) (value: kind, label: words.project_kind(kind)),
        ],
        value: filters.kind,
        onChanged: (kind) => onChanged(filters.withKind(kind)),
      ),
      _FilterField<ProjectReadiness?>(
        caption: words.project_ready_name,
        options: [
          (value: null, label: words.any),
          (value: ProjectReadiness.now, label: words.project_ready),
          (value: ProjectReadiness.later, label: words.project_still_built),
        ],
        value: filters.readiness,
        onChanged: (readiness) => onChanged(filters.withReadiness(readiness)),
      ),
    ];
    return Row(
      spacing: s12,
      children: [
        for (final field in fields)
          if (context.isMobile)
            Expanded(child: field)
          else
            SizedBox(width: _fieldWidth, child: field),
      ],
    );
  }
}

class _FilterField<T> extends StatelessWidget {
  const _FilterField({
    required this.caption,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String caption;
  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppPopover(
      width: 240,
      padding: const EdgeInsets.symmetric(vertical: s8),
      anchorBuilder: (context, toggle) => FieldButton(
        caption: caption,
        text: options.firstWhere((option) => option.value == value).label,
        isUsed: value != null,
        onTap: toggle,
      ),
      panelBuilder: (context, close) => OptionList<T>(
        options: options,
        value: value,
        onChosen: (value) {
          close();
          onChanged(value);
        },
      ),
    );
  }
}
