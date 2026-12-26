import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/brand.dart';
import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/city.dart';
import '../../extensions/navigation.dart';
import '../common/app_glyph.dart';
import '../common/app_popover.dart';
import '../common/pressable.dart';
import '../common/select_field.dart';

/// The logo, the city, the pages, the language and the account. A phone gives the pages a row of
/// their own.
class SiteHeader extends ConsumerWidget {
  const SiteHeader({super.key, required this.cityId});

  /// Rent, Buy and the new projects stay inside this city.
  final String cityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final path = context.location.path;
    final city = {if (cityId != City.firstId) 'city': cityId};
    final hasProjects = ref.watch(projectsProvider).value?.isNotEmpty ?? false;

    final pages = [
      for (final (page, label) in [
        (RoutePath.rent, words.nav_rent),
        (RoutePath.buy, words.nav_buy),
        if (hasProjects) (RoutePath.projects, words.nav_projects),
      ])
        _NavLink(
          label: label,
          isCurrent: path == page,
          onTap: () => context.go(RoutePath.withQuery(page, city)),
        ),
    ];

    final settings = ref.watch(siteSettingsProvider).value;
    final notice = settings?.noticeIn(context.languageCode);

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: kPaper,
        border: Border(bottom: BorderSide(color: kRule)),
      ),
      child: Column(
        children: [
          if (notice != null) _Notice(text: notice, href: settings?.noticeUrl),
          Container(
            height: kHeaderHeight,
            padding: EdgeInsets.symmetric(horizontal: context.gutter),
            child: Row(
              children: [
                _Logo(onTap: () => context.go(RoutePath.withQuery(RoutePath.initial, city))),
                SizedBox(
                  width: context.responsive(mobile: s4, tablet: s12, desktop: s32),
                ),
                _CityMenu(cityId: cityId),
                if (!context.isMobile) ...pages,
                const Spacer(),
                const _LanguageMenu(),
                _NavLink(
                  label: context.isMobile ? '' : words.nav_account,
                  semanticLabel: words.nav_account,
                  isCurrent: path == RoutePath.account,
                  icon: context.isMobile ? const GlyphIcon(AppGlyph.person, height: s22) : null,
                  onTap: () => context.go(RoutePath.account),
                ),
              ],
            ),
          ),
          if (context.isMobile)
            SizedBox(
              height: kTouchTarget,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: s8),
                children: pages,
              ),
            ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      isLink: true,
      label: kBrandName,
      builder: (context, _) => SizedBox(
        height: kTouchTarget,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: s12,
          children: [
            const BrandMark(height: s32),
            if (!context.isMobile) const Wordmark(height: s14),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.onTap,
    this.semanticLabel,
    this.isCurrent = false,
    this.icon,
  });

  final String label;

  /// What a screen reader says where only the icon shows.
  final String? semanticLabel;
  final VoidCallback onTap;
  final bool isCurrent;

  /// Drawn before the label.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      isLink: true,
      isSelected: isCurrent,
      label: label.isEmpty ? semanticLabel : null,
      builder: (context, isHovered) => Container(
        height: kTouchTarget,
        padding: EdgeInsets.symmetric(horizontal: context.isDesktop ? s14 : s8),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: s6,
              children: [
                ?icon,
                if (label.isNotEmpty) Text(label, maxLines: 1, style: context.strongText),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: s6,
              child: AnimatedScale(
                duration: kMotionSettle,
                curve: kMotionCurve,
                alignment: Alignment.centerLeft,
                scale: isHovered || isCurrent ? 1 : 0,
                child: Container(height: s2, color: kBronze),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Changes the city and stays on the same kind of page.
class _CityMenu extends ConsumerWidget {
  const _CityMenu({required this.cityId});

  static const Set<String> _pagesWithCity = {
    RoutePath.initial,
    RoutePath.rent,
    RoutePath.buy,
    RoutePath.projects,
  };

  final String cityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cities = ref.watch(citiesProvider).value ?? const [];
    final current = cities.where((city) => city.id == cityId).firstOrNull;
    if (current == null) return const SizedBox.shrink();

    final words = context.localization;
    final path = context.location.path;
    final countries = <String, List<City>>{};
    for (final city in cities) {
      countries.putIfAbsent(city.country, () => []).add(city);
    }

    return AppPopover(
      width: 240,
      padding: const EdgeInsets.symmetric(vertical: s12),
      anchorBuilder: (context, toggle) => Tooltip(
        message: words.site_change_city(context.cityName(current)),
        child: _MenuButton(label: context.cityName(current), onTap: toggle),
      ),
      panelBuilder: (context, close) => ListView(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        children: [
          for (final MapEntry(key: country, value: inside) in countries.entries) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(s16, s4, s16, 0),
              child: Text(words.country_name(country), style: context.smallText.muted),
            ),
            for (final city in inside)
              OptionTile(
                label: context.cityName(city),
                isChosen: city.id == cityId,
                onTap: () {
                  close();
                  context.go(
                    RoutePath.withQuery(_pagesWithCity.contains(path) ? path : RoutePath.initial, {
                      if (city.id != City.firstId) 'city': city.id,
                    }),
                  );
                },
              ),
          ],
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      builder: (context, _) => Container(
        height: kTouchTarget,
        padding: EdgeInsets.symmetric(horizontal: context.isDesktop ? s14 : s8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: s6,
          children: [
            Text(label, style: context.strongText),
            const GlyphIcon(AppGlyph.chevron, height: s6),
          ],
        ),
      ),
    );
  }
}

class _LanguageMenu extends ConsumerWidget {
  const _LanguageMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider);
    return AppPopover(
      width: 176,
      padding: const EdgeInsets.symmetric(vertical: s8),
      anchorBuilder: (context, toggle) => Tooltip(
        message: context.localization.site_language,
        child: _NavLink(
          label: context.isMobile ? '' : kLanguageNames[current.languageCode]!,
          icon: const GlyphIcon(AppGlyph.globe, height: s22),
          onTap: toggle,
        ),
      ),
      panelBuilder: (context, close) => OptionList(
        options: [
          for (final locale in kSupportedLocales)
            (value: locale, label: kLanguageNames[locale.languageCode]!),
        ],
        value: current,
        onChosen: (locale) {
          close();
          ref.read(localeProvider.notifier).setLocale(locale);
        },
      ),
    );
  }
}

/// News from the people behind the site, above everything else.
class _Notice extends StatelessWidget {
  const _Notice({required this.text, required this.href});

  final String text;
  final String? href;

  @override
  Widget build(BuildContext context) {
    final href = this.href;
    final style = context.smallText.onNavy;
    return Container(
      width: double.infinity,
      color: kNavy,
      padding: EdgeInsets.symmetric(horizontal: context.gutter),
      constraints: const BoxConstraints(minHeight: kTouchTarget),
      alignment: Alignment.centerLeft,
      child: href == null
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: s8),
              child: Text(text, style: style),
            )
          : TextLink(text, style: style, isUnderlined: true, onTap: () => context.followLink(href)),
    );
  }
}
