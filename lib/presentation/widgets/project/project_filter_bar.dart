import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../domain/models/project_filters.dart';
import '../common/select_field.dart';

/// Filters by project type and completion status.
class ProjectFilterBar extends StatelessWidget {
  const ProjectFilterBar({super.key, required this.filters, required this.onChanged});

  static const double _fieldWidth = 240;

  final ProjectFilters filters;
  final ValueChanged<ProjectFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final fields = [
      MenuField<String?>(
        caption: l10n.project_type,
        options: [
          (value: null, label: l10n.any),
          for (final kind in ProjectFilters.kinds) (value: kind, label: l10n.project_kind(kind)),
        ],
        value: filters.kind,
        onChanged: (kind) => onChanged(filters.withKind(kind)),
      ),
      MenuField<ProjectReadiness?>(
        caption: l10n.project_ready_name,
        options: [
          (value: null, label: l10n.any),
          (value: ProjectReadiness.now, label: l10n.project_ready),
          (value: ProjectReadiness.later, label: l10n.project_still_built),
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
