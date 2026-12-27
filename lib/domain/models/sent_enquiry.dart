import 'package:freezed_annotation/freezed_annotation.dart';

import 'named.dart';

part 'sent_enquiry.freezed.dart';
part 'sent_enquiry.g.dart';

/// Just the names of a building.
@freezed
abstract class Names with _$Names implements Named {
  const factory Names({required String nameEn, required String nameTh}) = _Names;

  factory Names.fromJson(Map<String, dynamic> json) => _$NamesFromJson(json);
}

/// The home an enquiry was about.
@freezed
abstract class EnquiredHome with _$EnquiredHome {
  const factory EnquiredHome({required String slug, required Names building}) = _EnquiredHome;

  factory EnquiredHome.fromJson(Map<String, dynamic> json) => _$EnquiredHomeFromJson(json);
}

/// The project an enquiry was about.
@freezed
abstract class EnquiredProject with _$EnquiredProject implements Named {
  const factory EnquiredProject({
    required String slug,
    required String nameEn,
    required String nameTh,
  }) = _EnquiredProject;

  factory EnquiredProject.fromJson(Map<String, dynamic> json) => _$EnquiredProjectFromJson(json);
}

/// An enquiry the user sent to an agent or, for projects, to the team. Both [home] and [project]
/// are null once the listing has been taken down.
@freezed
abstract class SentEnquiry with _$SentEnquiry {
  const factory SentEnquiry({
    required String id,
    required String message,
    @JsonKey(name: 'created_at') required DateTime sentAt,
    @JsonKey(name: 'listing') EnquiredHome? home,
    EnquiredProject? project,
  }) = _SentEnquiry;

  factory SentEnquiry.fromJson(Map<String, dynamic> json) => _$SentEnquiryFromJson(json);
}
