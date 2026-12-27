import 'package:intl/intl.dart';

import '../../domain/models/city.dart';

final NumberFormat _whole = NumberFormat('#,##0', 'en_US');
final NumberFormat _compact = NumberFormat.compact(locale: 'en_US');

/// Locals write "Ks", but the ISO code is clearer to someone moving to Yangon.
extension on Currency {
  String get sign => switch (this) {
    Currency.thb => '฿',
    Currency.mmk => 'MMK ',
  };
}

String formatMoney(num amount, Currency currency) => '${currency.sign}${_whole.format(amount)}';

/// Abbreviated, e.g. ฿24.5K or MMK 1.5M. For map pins and buttons.
String formatShortMoney(num amount, Currency currency) =>
    '${currency.sign}${_compact.format(amount)}';

/// Drops the trailing zero: 34 and 46.5, never 34.0.
String formatSize(double sqm) => NumberFormat('#,##0.#', 'en_US').format(sqm);
