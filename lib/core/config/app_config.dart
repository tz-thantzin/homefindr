/// Backend endpoints. Everything here ships in the web build, so treat it all as public.
///
/// The publishable key is safe because row level security limits what it can read. Never add a
/// secret key. Override per environment with `--dart-define=SUPABASE_URL=...`.
abstract final class AppConfig {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://zhxwpeyxrrqniuzbslcc.supabase.co',
  );

  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_LuI0jox56utBNGVKutONJw_RS3OpsAl',
  );

  /// The public Next Key site. Hosts the sample photos and handles enquiries.
  static const String siteUrl = String.fromEnvironment(
    'NEXTKEY_SITE_URL',
    defaultValue: 'https://nextkey-web.aptivern-admin.workers.dev',
  );

  /// Base map style. Free, no API key needed.
  static const String streetsUrl = 'https://tiles.openfreemap.org/styles/positron';

  /// Photos uploaded by agents.
  static const String photosUrl = String.fromEnvironment(
    'NEXTKEY_PHOTOS_URL',
    defaultValue: 'https://nextkey-admin.aptivern-admin.workers.dev/api/photos',
  );
}
