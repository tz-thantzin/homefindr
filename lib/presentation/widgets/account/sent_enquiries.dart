import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/visitor_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/sent_enquiry.dart';
import '../common/async_view.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';

/// What somebody wrote to agents and to the team.
class SentEnquiriesSection extends ConsumerWidget {
  const SentEnquiriesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    return AsyncView(
      value: ref.watch(sentEnquiriesProvider),
      onRetry: () => ref.invalidate(sentEnquiriesProvider),
      placeholder: const Skeleton(height: 120),
      builder: (enquiries) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(words.sent_enquiries),
          const SizedBox(height: s8),
          if (enquiries.isEmpty)
            Text(words.sent_enquiries_empty, style: context.bodyText.muted)
          else
            Padding(
              padding: const EdgeInsets.only(top: s12),
              child: Column(
                spacing: s12,
                children: [for (final enquiry in enquiries) _EnquiryLine(enquiry)],
              ),
            ),
        ],
      ),
    );
  }
}

class _EnquiryLine extends StatelessWidget {
  const _EnquiryLine(this.enquiry);

  final SentEnquiry enquiry;

  @override
  Widget build(BuildContext context) {
    final SentEnquiry(:home, :project, :message, :sentAt) = enquiry;
    final nameStyle = context.strongText.copyWith(fontSize: tx18);
    final about = switch ((home, project)) {
      (final home?, _) => (context.nameOf(home.building), RoutePath.property(home.slug)),
      (_, final project?) => (context.nameOf(project), RoutePath.project(project.slug)),
      _ => null,
    };

    return Panel(
      padding: const EdgeInsets.all(s16),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: s24,
              children: [
                if (about case (final name, final path))
                  TextLink(name, style: nameStyle, onTap: () => context.go(path))
                else
                  Text(context.localization.home_hidden, style: nameStyle),
                Text(
                  DateFormat.yMMMd(context.languageCode).format(sentAt.toLocal()),
                  style: context.smallText.muted,
                ),
              ],
            ),
            Text(message, style: context.bodyText),
          ],
        ),
      ),
    );
  }
}
