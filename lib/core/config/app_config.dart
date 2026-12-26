/// Where the data comes from. Every value here is public: it is part of any web build.
///
/// Row level security decides what the publishable key may read. Never put a secret key here.
/// Override per environment with `--dart-define=SUPABASE_URL=...`.
abstract final class AppConfig {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://zhxwpeyxrrqniuzbslcc.supabase.co',
  );

  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_LuI0jox56utBNGVKutONJw_RS3OpsAl',
  );

  /// The public Next Key site. It serves the sample photos and takes enquiries.
  static const String siteUrl = String.fromEnvironment(
    'NEXTKEY_SITE_URL',
    defaultValue: 'https://nextkey-web.aptivern-admin.workers.dev',
  );

  /// The streets under the results. Free to use, with no key.
  static const String streetsUrl = 'https://tiles.openfreemap.org/styles/positron';

  /// Serves the photos that agents upload.
  static const String photosUrl = String.fromEnvironment(
    'NEXTKEY_PHOTOS_URL',
    defaultValue: 'https://nextkey-admin.aptivern-admin.workers.dev/api/photos',
  );
}
