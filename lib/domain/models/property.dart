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

  /// Anything else a visitor should not count on.
  hidden,
}

/// Why a home can no longer be had. The names are those of the translations.
enum GoneReason { rented, sold, unconfirmed }

@freezed
abstract class PropertyPhoto with _$PropertyPhoto {
  const PropertyPhoto._();

  const factory PropertyPhoto({
    required String path,
    required String altEn,
    required String altTh,

    /// Fills the frame until the photo arrives, such as `#736a63`.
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

    /// Names the home in its address.
    required String slug,
    required Deal deal,
    @JsonKey(unknownEnumValue: PropertyStatus.hidden) required PropertyStatus status,
    required DateTime confirmedAt,

    /// Monthly rent, or the full price of a home for sale.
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

    /// Rent paid before moving in, the first month included.
    int? advanceMonths,
    int? depositMonths,
    int? agentFee,
    int? minimumLeaseMonths,

    /// Takes a home for sale off the market.
    int? bookingDeposit,
    int? downPaymentPercent,

    /// Null unless the agent chose to show it.
    @JsonKey(readValue: _readLineId) String? lineId,

    /// Only the page of one home asks for it.
    Agent? agent,
  }) = _Property;

  factory Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);

  /// Agents confirm each home this often, or it leaves search.
  static const Duration confirmationWindow = Duration(days: 14);

  bool get isRent => deal == Deal.rent;

  int daysSinceConfirmed(DateTime now) {
    final days = now.difference(confirmedAt).inDays;
    return days < 0 ? 0 : days;
  }

  /// Null while the home is available.
  GoneReason? goneReason(DateTime now) {
    return switch (status) {
      PropertyStatus.rented => GoneReason.rented,
      PropertyStatus.sold => GoneReason.sold,
      PropertyStatus.published when now.difference(confirmedAt) < confirmationWindow => null,
      _ => GoneReason.unconfirmed,
    };
  }

  /// Agent fees are normally paid by the owner, so most homes have none.
  int get moveInCost {
    return price * ((advanceMonths ?? 0) + (depositMonths ?? 0)) + (agentFee ?? 0);
  }
}

final RegExp _lineIdPattern = RegExp(r'^@?[a-z0-9._-]{4,20}$', caseSensitive: false);

Object? _readLineId(Map<dynamic, dynamic> json, String _) {
  final id = (json['contact'] as Map?)?['shown_line'];
  return id is String && _lineIdPattern.hasMatch(id) ? id : null;
}
