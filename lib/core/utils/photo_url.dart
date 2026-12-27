import '../config/app_config.dart';

/// Sample photos start with a slash and live on the site. Everything else is in the photo store.
String photoUrl(String path) {
  return path.startsWith('/') ? '${AppConfig.siteUrl}$path' : '${AppConfig.photosUrl}/$path';
}
