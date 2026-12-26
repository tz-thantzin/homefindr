import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/brand.dart';
import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/site_settings.dart';
import '../../extensions/enquiry.dart';
import '../common/app_glyph.dart';
import '../common/pressable.dart';

class SiteFooter extends ConsumerWidget {
  const SiteFooter({super.key, required this.cityId});

  final String cityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final settings = ref.watch(siteSettingsProvider).value;
    final quiet = context.smallText.mutedOnNavy;

    final promise = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BrandMark(height: s48),
        const SizedBox(height: s20),
        Text(words.site_promise, style: context.sectionText.onNavy),
        const SizedBox(height: s8),
        // Shares of the width, because the page asks the footer for its height beforehand, and a
        // largest width would not count in the answer.
        Row(
          children: [
            Expanded(flex: 7, child: Text(words.site_rule, style: context.bodyText.mutedOnNavy)),
            if (!context.isMobile) const Spacer(flex: 4),
          ],
        ),
      ],
    );
    final pages = ref.watch(sitePagesProvider).value ?? const [];
    final hasProjects = ref.watch(projectsProvider).value?.isNotEmpty ?? false;
    final links = _FooterLinks(cityId: cityId, hasProjects: hasProjects);
    final contact = settings != null && settings.hasContact ? _FooterContact(settings) : null;

    return Container(
      width: double.infinity,
      color: kNavy,
      padding: EdgeInsets.fromLTRB(context.gutter, s48, context.gutter, s32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (context.isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s96,
              children: [
                Expanded(child: promise),
                links,
                ?contact,
              ],
            )
          else ...[
            promise,
            const SizedBox(height: s40),
            Wrap(spacing: s96, runSpacing: s32, children: [links, ?contact]),
          ],
          const SizedBox(height: s32),
          const Divider(color: kNavyRule),
          const SizedBox(height: s20),
          if (settings?.isPreview ?? false) Text(words.site_sample, style: quiet),
          Text(words.site_station_source, style: quiet),
          if (pages.isNotEmpty) ...[
            const SizedBox(height: s8),
            Wrap(
              spacing: s24,
              children: [
                for (final page in pages)
                  TextLink(
                    page.titleIn(context.languageCode),
                    style: context.smallText.onNavy,
                    onTap: () => context.go(RoutePath.page(page.id)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: s8),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: s32,
              children: [
                Text(words.site_copyright(kBrandName), style: quiet),
                const _PoweredBy(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.cityId, required this.hasProjects});

  final String cityId;

  /// Without any, there is no link to them.
  final bool hasProjects;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final city = {if (cityId != City.firstId) 'city': cityId};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(words.site_explore, style: context.strongText.onNavy),
        const SizedBox(height: s4),
        for (final (label, open) in [
          (words.nav_rent, () => context.go(RoutePath.withQuery(RoutePath.rent, city))),
          (words.nav_buy, () => context.go(RoutePath.withQuery(RoutePath.buy, city))),
          if (hasProjects)
            (words.nav_projects, () => context.go(RoutePath.withQuery(RoutePath.projects, city))),
          (words.nav_compare, () => context.go(RoutePath.compare)),
          (words.nav_account, () => context.go(RoutePath.account)),
          // Adding a home needs its photos, and only the server of Next Key may store those.
          (words.nav_agents, () => openAgentWorkspace(context.languageCode)),
        ])
          TextLink(label, onTap: open, style: context.bodyText.mutedOnNavy, hoverColor: kAlabaster),
      ],
    );
  }
}

/// Who built it. Only their name is the link, and it stands elsewhere in each language.
class _PoweredBy extends StatelessWidget {
  const _PoweredBy();

  static const String _name = 'Aptivern';
  static final Uri _site = Uri.parse('https://aptivern.com');

  @override
  Widget build(BuildContext context) {
    final [before, after] = context.localization.site_powered_by('\n').split('\n');
    final style = context.smallText.mutedOnNavy;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(before, style: style),
        TextLink(
          _name,
          style: context.smallStrongText.onNavy,
          isUnderlined: true,
          onTap: () => launchUrl(_site, mode: LaunchMode.externalApplication),
        ),
        Text(after, style: style),
      ],
    );
  }
}

/// How to reach the people behind the site. Only what the team filled in.
class _FooterContact extends StatelessWidget {
  const _FooterContact(this.settings);

  final SiteSettings settings;

  @override
  Widget build(BuildContext context) {
    final SiteSettings(:phone, :email, :lineUrl, :facebookUrl, :instagramUrl) = settings;
    final address = settings.addressIn(context.languageCode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.localization.nav_contact, style: context.strongText.onNavy),
        const SizedBox(height: s4),
        for (final (label, url) in [
          if (phone != null) (phone, 'tel:${phone.replaceAll(RegExp(r'[^+\d]'), '')}'),
          if (email != null) (email, 'mailto:$email'),
          if (lineUrl != null) ('LINE', lineUrl),
          if (facebookUrl != null) ('Facebook', facebookUrl),
          if (instagramUrl != null) ('Instagram', instagramUrl),
        ])
          TextLink(
            label,
            onTap: () => launchUrl(Uri.parse(url)),
            style: context.bodyText.mutedOnNavy,
            hoverColor: kAlabaster,
          ),
        if (address != null) Text(address, style: context.bodyText.mutedOnNavy),
      ],
    );
  }
}
