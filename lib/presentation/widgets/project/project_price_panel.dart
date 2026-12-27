import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/project.dart';
import '../../../l10n/app_localizations.dart';
import '../../extensions/enquiry.dart';
import '../../extensions/property_text.dart';
import '../common/app_button.dart';
import '../common/page_parts.dart';

typedef _Payment = ({String label, String value, String? note});

/// Starting price and payment plan.
class ProjectPricePanel extends StatelessWidget {
  const ProjectPricePanel({super.key, required this.project, required this.city});

  final Project project;
  final City city;

  List<_Payment> _paymentsOf(AppLocalizations l10n) {
    String money(int amount) => formatMoney(amount, city.currency);
    return [
      if (project.bookingFee case final fee?)
        (label: l10n.project_booking, value: money(fee), note: null),
      if (project.downPaymentPercent case final percent?)
        (label: l10n.project_down(percent), value: money(project.shareOf(percent)), note: null),
      if (project.restPercent case final percent?)
        (
          label: l10n.project_rest(percent),
          value: money(project.shareOf(percent)),
          note: l10n.project_rest_how,
        ),
      if ((project.installmentPercent, project.installmentMonths) case (
        final percent?,
        final months?,
      ))
        (
          label: l10n.project_later(percent),
          value: money(project.shareOf(percent)),
          note: switch (project.installmentInterest) {
            null => l10n.project_later_open(months),
            0 => l10n.project_later_free(
              months,
              money((project.shareOf(percent) / months).round()),
            ),
            final rate => l10n.project_later_rate(months, formatRate(rate)),
          },
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final plan = _paymentsOf(l10n);
    final days = project.daysSinceConfirmed(DateTime.now());

    return Panel(
      radius: kRadiusSheet,
      padding: EdgeInsets.all(context.isDesktop ? s24 : s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PriceText(
            l10n.project_from(formatMoney(project.priceFrom, city.currency)),
            style: context.priceText.copyWith(fontSize: tx32),
          ),
          const SizedBox(height: s4),
          Text(l10n.readyOf(project), style: context.strongText),
          Text(l10n.project_confirmed(days), style: context.bodyText.muted),
          if (plan.isNotEmpty) ...[
            const SizedBox(height: s20),
            Text(l10n.project_plan, style: context.titleText.copyWith(fontWeight: semiBold)),
            const SizedBox(height: s8),
            for (final (:label, :value, :note) in plan) ...[
              FactRow(label: label, value: value, rule: kRule),
              if (note != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: s10),
                  child: Text(note, style: context.smallText),
                ),
            ],
            const Divider(),
            const SizedBox(height: s10),
            Text(l10n.project_plan_how, style: context.smallText.muted),
          ],
          if (context.isDesktop) ...[
            const SizedBox(height: s20),
            AppButton(
              label: l10n.project_ask,
              look: ButtonLook.bronze,
              isWide: true,
              onPressed: () => enquireAboutProject(project, context.languageCode),
            ),
          ],
        ],
      ),
    );
  }
}
