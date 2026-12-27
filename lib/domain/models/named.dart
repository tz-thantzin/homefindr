/// Anything with an English and a Thai name. Other languages use the English one, which is also
/// what local signs show.
abstract interface class Named {
  String get nameEn;
  String get nameTh;
}

extension NamedX on Named {
  String nameIn(String languageCode) {
    return languageCode == 'th' && nameTh.isNotEmpty ? nameTh : nameEn;
  }
}
