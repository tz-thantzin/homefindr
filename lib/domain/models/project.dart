import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/geo.dart';
import 'building.dart';
import 'named.dart';
import 'property.dart';

part 'project.freezed.dart';
part 'project.g.dart';

/// A new development. Null fields haven't been announced by the developer.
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

    /// First day of the expected completion month.
    DateTime? readyOn,
    int? bookingFee,
    int? downPaymentPercent,

    /// Paid to the developer after moving in.
    int? installmentPercent,
    int? installmentMonths,
    double? installmentInterest,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

  GeoPoint get position => (lat: lat, lon: lon);

  String aboutIn(String languageCode) => about[languageCode] ?? about['en'] ?? '';

  int daysSinceConfirmed(DateTime now) {
    final days = now.difference(confirmedAt).inDays;
    return days < 0 ? 0 : days;
  }

  /// [percent] of the starting price.
  int shareOf(int percent) => (priceFrom * percent / 100).round();

  /// Percent due when moving in. Null if the developer hasn't published a payment plan.
  int? get restPercent {
    if (downPaymentPercent == null && installmentPercent == null) return null;
    final rest = 100 - (downPaymentPercent ?? 0) - (installmentPercent ?? 0);
    return rest > 0 ? rest : null;
  }
}
