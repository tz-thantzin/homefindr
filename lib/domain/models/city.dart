import 'package:freezed_annotation/freezed_annotation.dart';

part 'city.freezed.dart';
part 'city.g.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum Currency { thb, mmk }

@freezed
abstract class City with _$City {
  const City._();

  const factory City({
    required String id,
    required String country,
    required Currency currency,
    required String nameEn,
    required String nameTh,
    required String nameMy,
    required String nameJa,
    required double lat,
    required double lon,
    required bool isOpen,
  }) = _City;

  factory City.fromJson(Map<String, dynamic> json) => _$CityFromJson(json);

  /// The city of an address that names none. It is always open.
  static const String firstId = 'bangkok';

  bool get isInThailand => country == 'th';

  /// Cities are the only places with a name in Burmese and Japanese as well.
  String nameIn(String languageCode) {
    final name = switch (languageCode) {
      'th' => nameTh,
      'my' => nameMy,
      'ja' => nameJa,
      _ => nameEn,
    };
    return name.isEmpty ? nameEn : name;
  }
}
