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

/// From which price, and how it is paid over the years.
class ProjectPricePanel extends StatelessWidget {
  const ProjectPricePanel({super.key, required this.project, required this.city});

  final Project project;
  final City city;

  List<_Payment> _planOf(AppLocalizations words) {
    String money(int amount) => formatMoney(amount, city.currency);
    return [
      if (project.bookingFee case final fee?)
        (label: words.project_booking, value: money(fee), note: null),
      if (project.downPaymentPercent case final percent?)
        (label: words.project_down(percent), value: money(project.shareOf(percent)), note: null),
      if (project.restPercent case final percent?)
        (
          label: words.project_rest(percent),
          value: money(project.shareOf(percent)),
          note: words.project_rest_how,
        ),
      if ((project.installmentPercent, project.installmentMonths) case (
        final percent?,
        final months?,
      ))
        (
          label: words.project_later(percent),
          value: money(project.shareOf(percent)),
          note: switch (project.installmentInterest) {
            null => words.project_later_open(months),
            0 => words.project_later_free(
              months,
              money((project.shareOf(percent) / months).round()),
            ),
            final rate => words.project_later_rate(months, formatRate(rate)),
          },
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final plan = _planOf(words);
    final days = DateTime.now().difference(project.confirmedAt).inDays;

    return Panel(
      radius: kRadiusSheet,
      padding: EdgeInsets.all(context.isDesktop ? s24 : s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PriceText(
            words.project_from(formatMoney(project.priceFrom, city.currency)),
            style: context.priceText.copyWith(fontSize: tx32),
          ),
          const SizedBox(height: s4),
          Text(words.readyOf(project), style: context.strongText),
          Text(words.project_confirmed(days < 0 ? 0 : days), style: context.bodyText.muted),
          if (plan.isNotEmpty) ...[
            const SizedBox(height: s20),
            Text(words.project_plan, style: context.titleText.copyWith(fontWeight: semiBold)),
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
            Text(words.project_plan_how, style: context.smallText.muted),
          ],
          if (context.isDesktop) ...[
            const SizedBox(height: s20),
            AppButton(
              label: words.project_ask,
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
