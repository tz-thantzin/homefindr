import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/loan.dart';
import '../../extensions/property_text.dart';
import '../common/page_parts.dart';
import '../common/section_title.dart';

/// What a loan for this home would cost each month.
class LoanCalculator extends StatefulWidget {
  const LoanCalculator({super.key, required this.loan, required this.currency});

  final Loan loan;
  final Currency currency;

  @override
  State<LoanCalculator> createState() => _LoanCalculatorState();
}

class _LoanCalculatorState extends State<LoanCalculator> {
  late Loan _loan = widget.loan;

  void _change({int? down, int? years, double? rate}) => setState(() {
    _loan = Loan(
      price: _loan.price,
      downPaymentPercent: down ?? _loan.downPaymentPercent,
      years: years ?? _loan.years,
      rate: rate ?? _loan.rate,
    );
  });

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    String money(num amount) => formatMoney(amount, widget.currency);

    return Panel(
      radius: kRadiusSheet,
      padding: EdgeInsets.all(context.isMobile ? s20 : s28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(words.loan_title),
          const SizedBox(height: s20),
          _LoanSlider(
            label: words.loan_down,
            valueText: words.loan_down_value(_loan.downPaymentPercent, money(_loan.downPayment)),
            value: _loan.downPaymentPercent.toDouble(),
            max: 80,
            divisions: 16,
            onChanged: (value) => _change(down: value.round()),
          ),
          _LoanSlider(
            label: words.loan_years,
            valueText: words.loan_years_value(_loan.years),
            value: _loan.years.toDouble(),
            min: 5,
            max: 35,
            divisions: 30,
            onChanged: (value) => _change(years: value.round()),
          ),
          _LoanSlider(
            label: words.loan_rate,
            valueText: words.loan_rate_value(formatRate(_loan.rate)),
            value: _loan.rate,
            min: 1,
            max: 12,
            divisions: 44,
            onChanged: (value) => _change(rate: value),
          ),
          const SizedBox(height: s8),
          FactRow(label: words.loan_borrowed, value: money(_loan.borrowed), rule: kRule),
          FactRow(label: words.loan_interest, value: money(_loan.interest), rule: kRule),
          FactRow(
            label: words.monthly_loan,
            value: money(_loan.monthly),
            isStrong: true,
            rule: kNavy,
          ),
          Text(words.loan_estimate, style: context.smallText.muted),
        ],
      ),
    );
  }
}

class _LoanSlider extends StatelessWidget {
  const _LoanSlider({
    required this.label,
    required this.valueText,
    required this.value,
    required this.max,
    required this.divisions,
    required this.onChanged,
    this.min = 0,
  });

  final String label;
  final String valueText;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: s16,
          children: [
            Expanded(child: Text(label, style: context.smallStrongText)),
            Text(valueText, style: context.bodyText.tabular),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(
            context,
          ).copyWith(padding: const EdgeInsets.symmetric(vertical: s12)),
          child: Slider(
            min: min,
            max: max,
            divisions: divisions,
            value: value.clamp(min, max),
            semanticFormatterCallback: (_) => valueText,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(height: s8),
      ],
    );
  }
}
