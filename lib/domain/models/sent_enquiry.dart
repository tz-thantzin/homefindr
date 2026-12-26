import 'package:freezed_annotation/freezed_annotation.dart';

import 'named.dart';

part 'sent_enquiry.freezed.dart';
part 'sent_enquiry.g.dart';

/// The names of a building or a project, where nothing else about it matters.
@freezed
abstract class Names with _$Names implements Named {
  const factory Names({required String nameEn, required String nameTh}) = _Names;

  factory Names.fromJson(Map<String, dynamic> json) => _$NamesFromJson(json);
}

/// The home that a message was about.
@freezed
abstract class EnquiredHome with _$EnquiredHome {
  const factory EnquiredHome({required String slug, required Names building}) = _EnquiredHome;

  factory EnquiredHome.fromJson(Map<String, dynamic> json) => _$EnquiredHomeFromJson(json);
}

/// The new project that a message was about.
@freezed
abstract class EnquiredProject with _$EnquiredProject implements Named {
  const factory EnquiredProject({
    required String slug,
    required String nameEn,
    required String nameTh,
  }) = _EnquiredProject;

  factory EnquiredProject.fromJson(Map<String, dynamic> json) => _$EnquiredProjectFromJson(json);
}

/// A message to an agent, or to the team about a project. Both are null once what it was about is
/// no longer on show.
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
