/// Something with a name in English and Thai. Signs in Thailand and Myanmar show the English name
/// too, so the other languages use that one.
abstract interface class Named {
  String get nameEn;
  String get nameTh;
}

extension NamedX on Named {
  String nameIn(String languageCode) {
    return languageCode == 'th' && nameTh.isNotEmpty ? nameTh : nameEn;
  }
}
