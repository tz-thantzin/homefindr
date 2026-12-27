import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

extension NavigationX on BuildContext {
  /// URL of the current page. Read from the router because `GoRouterState` isn't available on
  /// unknown routes.
  Uri get location => GoRouter.of(this).routerDelegate.currentConfiguration.uri;

  /// Opens a link from team-written content. Internal links may carry the site's language prefix,
  /// which this app doesn't use.
  Future<void> followLink(String href) async {
    if (!href.startsWith('/')) {
      await launchUrl(Uri.parse(href));
      return;
    }
    final path = href.replaceFirst(RegExp(r'^/(en|th|my|ja)(?=/|$)'), '');
    go((path.isEmpty ? '/' : path).replaceFirst(RegExp(r'^/homes/'), '/property/'));
  }
}
