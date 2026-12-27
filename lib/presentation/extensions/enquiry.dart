import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_config.dart';
import '../../domain/models/project.dart';
import '../../domain/models/property.dart';

// Anything that writes on behalf of a visitor needs the site's server, so these open the matching
// page there.

Future<void> enquireAboutProperty(Property property, String languageCode) =>
    openNextKey('homes/${property.slug}#enquire', languageCode);

Future<void> enquireAboutProject(Project project, String languageCode) =>
    openNextKey('projects/${project.slug}#enquire', languageCode);

/// There's no report form in the app. The home's page on the site has one.
Future<void> reportProperty(Property property, String languageCode) =>
    openNextKey('homes/${property.slug}', languageCode);

Future<void> deleteAccount(String languageCode) => openNextKey('account', languageCode);

/// Where agents manage their listings and messages.
Future<void> openAgentWorkspace(String languageCode) => openNextKey('agent', languageCode);

/// Languages the site supports. The app has one more.
const Set<String> _siteLanguages = {'en', 'th', 'my', 'ja'};

Future<void> openNextKey(String page, String languageCode) async {
  final language = _siteLanguages.contains(languageCode) ? languageCode : 'en';
  await launchUrl(
    Uri.parse('${AppConfig.siteUrl}/$language/$page'),
    mode: LaunchMode.externalApplication,
  );
}
