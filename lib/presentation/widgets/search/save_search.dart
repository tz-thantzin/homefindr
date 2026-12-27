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

/// Saves the current search. Email alerts are a separate opt-in, since that needs explicit consent.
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
        // Reset the form when the search changes.
        child: _SaveSearchForm(key: ValueKey(filters), filters: filters, onLeave: close),
      ),
    );
  }
}

enum _SaveStatus { saved, full, failed }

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
  _SaveStatus? _status;

  void _goToSignIn() {
    widget.onLeave();
    context.go(RoutePath.accountThen(RoutePath.searchFor(widget.filters)));
  }

  Future<void> _save() async {
    if (ref.read(sessionProvider) == null) return _goToSignIn();
    setState(() => _isSaving = true);
    _SaveStatus status;
    try {
      final result = await ref
          .read(savedSearchesProvider.notifier)
          .save(widget.filters, emailsAlerts: _emailsAlerts);
      status = result == SaveSearchResult.saved ? _SaveStatus.saved : _SaveStatus.full;
    } on SignedOut {
      if (mounted) _goToSignIn();
      return;
    } on Exception {
      status = _SaveStatus.failed;
    }
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _status = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Keep the auto-dispose provider alive while the panel is open, or saving could outlive it.
    if (ref.watch(sessionProvider) != null) ref.watch(savedSearchesProvider);
    final l10n = context.localization;
    final title = context.titleText.copyWith(fontWeight: semiBold);

    if (_status == _SaveStatus.saved) {
      return Semantics(
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.search_saved, style: title),
            TextLink(
              l10n.see_saved_searches,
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
        Text(l10n.save_search, style: title),
        const SizedBox(height: s12),
        TickBox(
          label: l10n.email_me,
          isTicked: _emailsAlerts,
          onChanged: (isTicked) => setState(() => _emailsAlerts = isTicked),
        ),
        if (_status case final status?) ...[
          const SizedBox(height: s8),
          Semantics(
            liveRegion: true,
            child: Text(
              status == _SaveStatus.full ? l10n.searches_full : l10n.save_failed,
              style: context.strongText,
            ),
          ),
        ],
        const SizedBox(height: s16),
        AppButton(label: l10n.save, isWide: true, onPressed: _isSaving ? null : _save),
      ],
    );
  }
}
