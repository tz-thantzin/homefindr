import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/providers/visitor_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/property_filters.dart';
import '../../../domain/models/saved_search.dart';
import '../../../domain/models/session.dart';
import '../common/app_button.dart';
import '../common/app_popover.dart';
import '../common/pressable.dart';
import '../common/tick_box.dart';

/// Keeps the search, and asks separately whether it may send emails. That tick is the consent.
class SaveSearch extends StatelessWidget {
  const SaveSearch({super.key, required this.filters});

  final PropertyFilters filters;

  @override
  Widget build(BuildContext context) {
    return AppPopover(
      width: 352,
      padding: const EdgeInsets.all(s20),
      anchorBuilder: (context, toggle) => TextLink(
        context.localization.save_search,
        isUnderlined: true,
        style: context.smallStrongText,
        onTap: toggle,
      ),
      panelBuilder: (context, close) => SingleChildScrollView(
        // Another search has not been saved yet.
        child: _SaveSearchForm(key: ValueKey(filters), filters: filters, onLeave: close),
      ),
    );
  }
}

enum _Answer { saved, full, failed }

class _SaveSearchForm extends ConsumerStatefulWidget {
  const _SaveSearchForm({super.key, required this.filters, required this.onLeave});

  final PropertyFilters filters;
  final VoidCallback onLeave;

  @override
  ConsumerState<_SaveSearchForm> createState() => _SaveSearchFormState();
}

class _SaveSearchFormState extends ConsumerState<_SaveSearchForm> {
  bool _emailsAlerts = false;
  bool _isSaving = false;
  _Answer? _answer;

  void _signInFirst() {
    widget.onLeave();
    context.go(RoutePath.accountThen(RoutePath.searchFor(widget.filters)));
  }

  Future<void> _save() async {
    if (ref.read(sessionProvider) == null) return _signInFirst();
    setState(() => _isSaving = true);
    _Answer answer;
    try {
      final result = await ref
          .read(savedSearchesProvider.notifier)
          .save(widget.filters, emailsAlerts: _emailsAlerts);
      answer = result == SaveSearchResult.saved ? _Answer.saved : _Answer.full;
    } on SignedOut {
      if (mounted) _signInFirst();
      return;
    } on Exception {
      answer = _Answer.failed;
    }
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _answer = answer;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Kept while the panel is open, so that saving does not start on a provider about to go.
    if (ref.watch(sessionProvider) != null) ref.watch(savedSearchesProvider);
    final words = context.localization;
    final title = context.titleText.copyWith(fontWeight: semiBold);

    if (_answer == _Answer.saved) {
      return Semantics(
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(words.search_saved, style: title),
            TextLink(
              words.see_saved_searches,
              isUnderlined: true,
              style: context.bodyText,
              onTap: () {
                widget.onLeave();
                context.go(RoutePath.account);
              },
            ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(words.save_search, style: title),
        const SizedBox(height: s12),
        TickBox(
          label: words.email_me,
          isTicked: _emailsAlerts,
          onChanged: (isTicked) => setState(() => _emailsAlerts = isTicked),
        ),
        if (_answer case final answer?) ...[
          const SizedBox(height: s8),
          Semantics(
            liveRegion: true,
            child: Text(
              answer == _Answer.full ? words.searches_full : words.save_failed,
              style: context.strongText,
            ),
          ),
        ],
        const SizedBox(height: s16),
        AppButton(label: words.save, isWide: true, onPressed: _isSaving ? null : _save),
      ],
    );
  }
}
