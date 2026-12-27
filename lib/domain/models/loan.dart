import 'dart:math' as math;

/// Fixed-rate loan with equal monthly payments. Real ones often start with a few cheaper years.
class Loan {
  const Loan({
    required this.price,
    this.downPaymentPercent = usualDownPayment,
    this.years = usualYears,
    this.rate = usualRate,
  });

  /// Typical terms in Thailand.
  static const int usualDownPayment = 20;
  static const int usualYears = 25;
  static const double usualRate = 6;

  final int price;
  final int downPaymentPercent;
  final int years;

  /// Annual interest rate in percent.
  final double rate;

  double get downPayment => price * downPaymentPercent / 100;
  double get borrowed => price - downPayment;

  double get monthly {
    final payments = years * 12;
    final monthlyRate = rate / 100 / 12;
    if (monthlyRate == 0) return borrowed / payments;
    return borrowed * monthlyRate / (1 - math.pow(1 + monthlyRate, -payments));
  }

  double get interest => monthly * years * 12 - borrowed;
}
