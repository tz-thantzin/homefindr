import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/session_provider.dart';
import '../../widgets/account/account_data.dart';
import '../../widgets/account/saved_homes.dart';
import '../../widgets/account/saved_searches.dart';
import '../../widgets/account/sent_enquiries.dart';
import '../../widgets/account/sign_in_card.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/pressable.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/layout/site_scaffold.dart';

/// Sign-in form, or the account overview once signed in.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key, required this.next});

  /// Where to go after signing in.
  final String next;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = ref.watch(sessionProvider.select((session) => session?.email));
    return SiteScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: Gutter(
            vertical: context.isDesktop ? s56 : s40,
            child: email == null
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: SignInCard(next: next),
                  )
                : _AccountOverview(email: email),
          ),
        ),
      ],
    );
  }
}

class _AccountOverview extends ConsumerWidget {
  const _AccountOverview({required this.email});

  final String email;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s56,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageTitle(l10n.account_title),
            const SizedBox(height: s6),
            Wrap(
              spacing: s24,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.signed_in_as(email), style: context.bodyText.muted),
                TextLink(
                  l10n.sign_out,
                  isUnderlined: true,
                  style: context.bodyText,
                  onTap: ref.read(sessionProvider.notifier).signOut,
                ),
              ],
            ),
          ],
        ),
        const SavedHomesSection(),
        const SavedSearchesSection(),
        const SentEnquiriesSection(),
        const AccountDataSection(),
      ],
    );
  }
}
