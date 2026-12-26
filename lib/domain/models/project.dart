import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/geo.dart';
import 'building.dart';
import 'named.dart';
import 'property.dart';

part 'project.freezed.dart';
part 'project.g.dart';

/// What a developer sells, before it is built or just after. Null is what nobody has said.
@freezed
abstract class Project with _$Project implements Named {
  const Project._();

  const factory Project({
    required String id,
    required String slug,
    required String nameEn,
    required String nameTh,
    required String kind,
    required String cityId,
    required double lat,
    required double lon,
    required int priceFrom,
    required bool sellsToForeigners,
    required bool isReady,
    required DateTime confirmedAt,
    @Default(<String, String>{}) Map<String, String> about,
    @Default(<String>[]) List<String> facilities,
    @Default(<PropertyPhoto>[]) List<PropertyPhoto> photos,
    @JsonKey(name: 'area') Area? district,
    String? developer,
    int? bedroomsFrom,
    int? bedroomsTo,
    double? sizeFrom,
    double? sizeTo,
    int? homes,
    int? floors,

    /// The first day of the month it should be ready in.
    DateTime? readyOn,
    int? bookingFee,
    int? downPaymentPercent,

    /// What may be paid to the developer after moving in.
    int? installmentPercent,
    int? installmentMonths,
    double? installmentInterest,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

  GeoPoint get position => (lat: lat, lon: lon);

  String aboutIn(String languageCode) => about[languageCode] ?? about['en'] ?? '';

  /// What [percent] of the cheapest home costs.
  int shareOf(int percent) => (priceFrom * percent / 100).round();

  /// Left to pay when moving in. Null while the developer has not said how the price is paid.
  int? get restPercent {
    if (downPaymentPercent == null && installmentPercent == null) return null;
    final rest = 100 - (downPaymentPercent ?? 0) - (installmentPercent ?? 0);
    return rest > 0 ? rest : null;
  }
}
