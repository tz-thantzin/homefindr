import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../domain/models/site_page.dart';
import '../../widgets/common/async_view.dart';
import '../../widgets/common/markup_view.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/page_not_found.dart';

/// A page written by the team, e.g. the privacy policy.
class SitePageScreen extends ConsumerWidget {
  const SitePageScreen({super.key, required this.pageId});

  static const double _maxTextWidth = 680;

  final String pageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(sitePageProvider(pageId));
    if (result.hasValue && result.value == null) return const PageNotFound();

    return SiteScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: Gutter(
            vertical: s48,
            child: AsyncView(
              value: result,
              onRetry: () => ref.invalidate(sitePageProvider(pageId)),
              placeholder: const Skeleton(height: 480),
              builder: (page) => Align(
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _maxTextWidth),
                  child: _PageContent(page!),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PageContent extends StatelessWidget {
  const _PageContent(this.page);

  final SitePage page;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final language = context.languageCode;
    final updatedAt = page.updatedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(page.titleIn(language)),
        if (updatedAt != null) ...[
          const SizedBox(height: s8),
          Text(
            l10n.page_changed(DateFormat.yMMMMd(language).format(updatedAt.toLocal())),
            style: context.bodyText.muted,
          ),
        ],
        if (page.isDraft) ...[
          const SizedBox(height: s8),
          Text(l10n.page_draft, style: context.strongText),
        ],
        const SizedBox(height: s28),
        MarkupView(page.bodyIn(language)),
      ],
    );
  }
}
