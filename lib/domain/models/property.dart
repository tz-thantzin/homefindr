import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/photo_url.dart';
import 'building.dart';

part 'property.freezed.dart';
part 'property.g.dart';

enum Deal { rent, sale }

enum Furnishing { furnished, partly, unfurnished }

enum PropertyStatus {
  published,
  rented,
  sold,

  /// Fallback for any status we don't know.
  hidden,
}

/// Why a home is no longer available. Case names match the translation keys.
enum GoneReason { rented, sold, unconfirmed }

@freezed
abstract class PropertyPhoto with _$PropertyPhoto {
  const PropertyPhoto._();

  const factory PropertyPhoto({
    required String path,
    required String altEn,
    required String altTh,

    /// Shown while the photo loads, e.g. `#736a63`.
    required String placeholderColour,
  }) = _PropertyPhoto;

  factory PropertyPhoto.fromJson(Map<String, dynamic> json) => _$PropertyPhotoFromJson(json);

  String get url => photoUrl(path);

  String altIn(String languageCode) => languageCode == 'th' ? altTh : altEn;
}

@freezed
abstract class Agent with _$Agent {
  const Agent._();

  const factory Agent({
    required String name,
    @Default(<String>[]) List<String> languages,
    DateTime? verifiedAt,
    @JsonKey(readValue: _readAgencyName) String? agencyName,
  }) = _Agent;

  factory Agent.fromJson(Map<String, dynamic> json) => _$AgentFromJson(json);

  bool get isVerified => verifiedAt != null;
}

Object? _readAgencyName(Map<dynamic, dynamic> json, String _) => (json['agency'] as Map?)?['name'];

@freezed
abstract class Property with _$Property {
  const Property._();

  const factory Property({
    required String id,

    /// URL identifier.
    required String slug,
    required Deal deal,
    @JsonKey(unknownEnumValue: PropertyStatus.hidden) required PropertyStatus status,
    required DateTime confirmedAt,

    /// Monthly rent, or the full sale price.
    required int price,
    required int bedrooms,
    required int bathrooms,
    required double sizeSqm,
    required Furnishing furnishing,
    required bool petsAllowed,
    required Building building,
    @Default(<PropertyPhoto>[]) List<PropertyPhoto> photos,
    int? floor,
    String? facing,
    String? quota,

    /// Months of rent paid up front, including the first.
    int? advanceMonths,
    int? depositMonths,
    int? agentFee,
    int? minimumLeaseMonths,

    /// Reserves a home for sale.
    int? bookingDeposit,
    int? downPaymentPercent,

    /// Null unless the agent opted to show it.
    @JsonKey(readValue: _readLineId) String? lineId,

    /// Only loaded on the details page.
    Agent? agent,
  }) = _Property;

  factory Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);

  /// Agents have to reconfirm within this window, or the home drops out of search.
  static const Duration confirmationWindow = Duration(days: 14);

  bool get isRent => deal == Deal.rent;

  int daysSinceConfirmed(DateTime now) {
    final days = now.difference(confirmedAt).inDays;
    return days < 0 ? 0 : days;
  }

  /// Null while the home is still available.
  GoneReason? goneReason(DateTime now) {
    return switch (status) {
      PropertyStatus.rented => GoneReason.rented,
      PropertyStatus.sold => GoneReason.sold,
      PropertyStatus.published when now.difference(confirmedAt) < confirmationWindow => null,
      _ => GoneReason.unconfirmed,
    };
  }

  /// The agent fee is usually paid by the owner, so it's often missing.
  int get moveInCost {
    return price * ((advanceMonths ?? 0) + (depositMonths ?? 0)) + (agentFee ?? 0);
  }
}

final RegExp _lineIdPattern = RegExp(r'^@?[a-z0-9._-]{4,20}$', caseSensitive: false);

Object? _readLineId(Map<dynamic, dynamic> json, String _) {
  final id = (json['contact'] as Map?)?['shown_line'];
  return id is String && _lineIdPattern.hasMatch(id) ? id : null;
}
