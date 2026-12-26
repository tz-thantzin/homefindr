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
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/page_not_found.dart';

/// A page that the team wrote, such as the privacy policy.
class SitePageScreen extends ConsumerWidget {
  const SitePageScreen({super.key, required this.pageId});

  static const double _lineLength = 680;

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
                  constraints: const BoxConstraints(maxWidth: _lineLength),
                  child: _Words(page!),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Words extends StatelessWidget {
  const _Words(this.page);

  final SitePage page;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final language = context.languageCode;
    final updatedAt = page.updatedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(page.titleIn(language), style: context.displayText)),
        if (updatedAt != null) ...[
          const SizedBox(height: s8),
          Text(
            words.page_changed(DateFormat.yMMMMd(language).format(updatedAt.toLocal())),
            style: context.bodyText.muted,
          ),
        ],
        if (page.isDraft) ...[
          const SizedBox(height: s8),
          Text(words.page_draft, style: context.strongText),
        ],
        const SizedBox(height: s28),
        MarkupView(page.bodyIn(language)),
      ],
    );
  }
}
