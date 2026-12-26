import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../extensions/enquiry.dart';
import '../../extensions/property_text.dart';
import '../common/app_button.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import 'compare_toggle.dart';
import 'property_badges.dart';

/// The price, what it takes to move in, and who to ask.
class PricePanel extends StatelessWidget {
  const PricePanel({
    super.key,
    required this.property,
    required this.city,
    required this.onChangeLoan,
  });

  final Property property;
  final City city;
  final VoidCallback onChangeLoan;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final gone = property.goneReason(DateTime.now());
    final agent = property.agent;

    return Panel(
      radius: kRadiusSheet,
      padding: EdgeInsets.all(context.isDesktop ? s24 : s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PriceText(
            formatMoney(property.price, city.currency),
            period: property.isRent ? words.a_month : null,
            style: context.priceText.copyWith(fontSize: tx32),
          ),
          Text(words.pricePerSqm(property, city), style: context.bodyText.muted),
          const SizedBox(height: s12),
          if (gone == null) ...[
            ConfirmedBadge(words.confirmed(property)),
            const SizedBox(height: s20),
            _Costs(costs: words.costsOf(property, city)),
            if (words.loanFor(property, city) != null)
              TextLink(
                words.loan_change,
                isUnderlined: true,
                style: context.smallText,
                onTap: onChangeLoan,
              ),
          ] else
            Text(words.listing_gone(gone.name), style: context.strongText),
          if (agent != null) ...[
            const SizedBox(height: s20),
            const Divider(),
            const SizedBox(height: s20),
            _AgentLine(agent: agent),
          ],
          if (gone == null) ..._actions(context),
          const SizedBox(height: s12),
          Wrap(
            spacing: s24,
            children: [
              SaveButton(propertyId: property.id, hasLabel: true),
              CompareToggle(property: property),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _actions(BuildContext context) {
    final words = context.localization;
    final lineId = property.lineId;
    return [
      const SizedBox(height: s20),
      // The bar at the bottom of a phone already has this button.
      if (context.isDesktop)
        AppButton(
          label: words.send_enquiry,
          look: ButtonLook.bronze,
          isWide: true,
          onPressed: () => enquireAboutProperty(property, context.languageCode),
        ),
      if (lineId != null) ...[
        const SizedBox(height: s12),
        LineButton(
          lineId: lineId,
          label: words.chat_on_line,
          about: words.line_about(context.nameOf(property.building)),
          isWide: true,
        ),
        const SizedBox(height: s8),
        // Someone without LINE on this device can type it into their phone.
        SelectableText.rich(
          TextSpan(
            text: '${words.line_id} ',
            style: context.smallText.muted,
            children: [TextSpan(text: lineId, style: context.smallText)],
          ),
        ),
      ],
    ];
  }
}

class _Costs extends StatelessWidget {
  const _Costs({required this.costs});

  final Costs costs;

  @override
  Widget build(BuildContext context) {
    final (:lines, :total, :note) = costs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (:label, :value) in lines) FactRow(label: label, value: value, rule: kRule),
        FactRow(label: total.label, value: total.value, isStrong: true, rule: kNavy),
        if (note != null) Text(note, style: context.smallText.muted),
      ],
    );
  }
}

class _AgentLine extends StatelessWidget {
  const _AgentLine({required this.agent});

  final Agent agent;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s14,
      children: [
        ExcludeSemantics(
          child: Container(
            width: s52,
            height: s52,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: kNavy, shape: BoxShape.circle),
            child: Text(
              agent.name.characters.firstOrNull ?? '',
              style: context.titleText.copyWith(color: kBronzeLight, height: 1),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(agent.name, style: context.strongText),
              for (final line in [
                agent.agencyName ?? words.independent_agent,
                if (agent.isVerified) words.verified,
                if (agent.languages.isNotEmpty) words.speaksOf(agent),
              ])
                Text(line, style: context.smallText.muted),
            ],
          ),
        ),
      ],
    );
  }
}

/// Keeps the price and the main action in view below a desktop.
class PriceBar extends StatelessWidget {
  const PriceBar({
    super.key,
    required this.price,
    required this.onEnquire,
    this.period,
    this.leading,
  });

  final String price;
  final String? period;
  final Widget? leading;
  final VoidCallback onEnquire;

  @override
  Widget build(BuildContext context) {
    final period = this.period;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: s12),
      decoration: const BoxDecoration(
        color: kPaper,
        border: Border(top: BorderSide(color: kRule)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          spacing: s8,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(price, style: context.strongText.tabular.copyWith(fontSize: tx20)),
                  if (period != null) Text(period, style: context.smallText.muted),
                ],
              ),
            ),
            ?leading,
            AppButton(
              label: context.localization.send_enquiry,
              look: ButtonLook.bronze,
              onPressed: onEnquire,
            ),
          ],
        ),
      ),
    );
  }
}
