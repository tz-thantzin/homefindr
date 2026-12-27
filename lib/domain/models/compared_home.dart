import 'named.dart';
import 'property.dart';

/// Just enough of a home to draw the compare tray without refetching it.
class ComparedHome implements Named {
  const ComparedHome({required this.slug, required this.nameEn, required this.nameTh, this.photo});

  ComparedHome.of(Property property)
    : this(
        slug: property.slug,
        nameEn: property.building.nameEn,
        nameTh: property.building.nameTh,
        photo: property.photos.firstOrNull?.path,
      );

  final String slug;
  @override
  final String nameEn;
  @override
  final String nameTh;

  /// Path of the main photo.
  final String? photo;

  /// Returns null for anything malformed or saved by an older version.
  static ComparedHome? tryParse(Object? json) => switch (json) {
    {'slug': final String slug, 'name_en': final String nameEn, 'name_th': final String nameTh} =>
      ComparedHome(
        slug: slug,
        nameEn: nameEn,
        nameTh: nameTh,
        photo: switch (json['photo']) {
          final String path => path,
          _ => null,
        },
      ),
    _ => null,
  };

  Map<String, Object?> toJson() => {
    'slug': slug,
    'name_en': nameEn,
    'name_th': nameTh,
    'photo': photo,
  };
}
