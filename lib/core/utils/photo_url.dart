import '../config/app_config.dart';

/// Sample photos are files of the site and start with a slash. The rest come from the photo store.
String photoUrl(String path) {
  return path.startsWith('/') ? '${AppConfig.siteUrl}$path' : '${AppConfig.photosUrl}/$path';
}
