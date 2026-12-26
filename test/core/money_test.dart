import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/utils/money.dart';
import 'package:homefindr/domain/models/city.dart';

void main() {
  test('writes prices in the currency of the city', () {
    expect(formatMoney(15500, Currency.thb), '฿15,500');
    expect(formatMoney(1500000, Currency.mmk), 'MMK 1,500,000');
  });

  test('shortens prices for the map', () {
    expect(formatShortMoney(24500, Currency.thb), '฿24.5K');
    expect(formatShortMoney(6900000, Currency.thb), '฿6.9M');
  });

  test('writes sizes without empty decimals', () {
    expect(formatSize(34), '34');
    expect(formatSize(46.5), '46.5');
  });
}
