import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

extension NavigationX on BuildContext {
  /// The page on show. It has no `GoRouterState` when its address does not exist.
  Uri get location => GoRouter.of(this).routerDelegate.currentConfiguration.uri;

  /// Follows a link that the team wrote. One of this site may still start with a language, which
  /// this app keeps out of its addresses.
  Future<void> followLink(String href) async {
    if (!href.startsWith('/')) {
      await launchUrl(Uri.parse(href));
      return;
    }
    final path = href.replaceFirst(RegExp(r'^/(en|th|my|ja)(?=/|$)'), '');
    go((path.isEmpty ? '/' : path).replaceFirst(RegExp(r'^/homes/'), '/property/'));
  }
}
