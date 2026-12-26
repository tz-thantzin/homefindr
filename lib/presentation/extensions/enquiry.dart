import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_config.dart';
import '../../domain/models/project.dart';
import '../../domain/models/property.dart';

// The public key may not do these things, so each one opens the page of the Next Key site that can.

Future<void> enquireAboutProperty(Property property, String languageCode) =>
    openNextKey('homes/${property.slug}#enquire', languageCode);

Future<void> enquireAboutProject(Project project, String languageCode) =>
    openNextKey('projects/${project.slug}#enquire', languageCode);

/// Tells the team that the page of a home is wrong.
Future<void> reportProperty(Property property, String languageCode) =>
    openNextKey('homes/${property.slug}', languageCode);

Future<void> deleteAccount(String languageCode) => openNextKey('account', languageCode);

/// Where agents add their homes and answer messages.
Future<void> openAgentWorkspace(String languageCode) => openNextKey('agent', languageCode);

/// The languages of that site.
const Set<String> _siteLanguages = {'en', 'th', 'my', 'ja'};

Future<void> openNextKey(String page, String languageCode) async {
  final language = _siteLanguages.contains(languageCode) ? languageCode : 'en';
  await launchUrl(
    Uri.parse('${AppConfig.siteUrl}/$language/$page'),
    mode: LaunchMode.externalApplication,
  );
}
