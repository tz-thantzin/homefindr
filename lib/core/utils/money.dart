import 'package:intl/intl.dart';

import '../../domain/models/city.dart';

final NumberFormat _whole = NumberFormat('#,##0', 'en_US');
final NumberFormat _compact = NumberFormat.compact(locale: 'en_US');

/// "Ks" is common in Yangon, but the code is clearer to someone moving there.
extension on Currency {
  String get sign => switch (this) {
    Currency.thb => '฿',
    Currency.mmk => 'MMK ',
  };
}

String formatMoney(num amount, Currency currency) => '${currency.sign}${_whole.format(amount)}';

/// ฿24.5K, MMK 1.5M. For pins and buttons, where a full price has no room.
String formatShortMoney(num amount, Currency currency) =>
    '${currency.sign}${_compact.format(amount)}';

/// 34 and 46.5, never 34.0.
String formatSize(double sqm) => NumberFormat('#,##0.#', 'en_US').format(sqm);
