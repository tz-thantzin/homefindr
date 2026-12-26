import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/api_providers.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/utils/save_file.dart';
import '../../extensions/enquiry.dart';
import '../common/app_button.dart';
import '../common/section_title.dart';

/// A copy of everything the site keeps about somebody, and the way to have it deleted.
class AccountDataSection extends ConsumerStatefulWidget {
  const AccountDataSection({super.key});

  @override
  ConsumerState<AccountDataSection> createState() => _AccountDataSectionState();
}

class _AccountDataSectionState extends ConsumerState<AccountDataSection> {
  static const String _fileName = 'next-key-data.json';

  bool _isBusy = false;
  bool _hasFailed = false;

  Future<void> _download() async {
    final session = ref.read(sessionProvider);
    if (session == null) return;
    setState(() {
      _isBusy = true;
      _hasFailed = false;
    });
    var hasFailed = false;
    try {
      final data = await ref.read(visitorRepositoryProvider).accountData(session.userId);
      saveTextFile(
        _fileName,
        const JsonEncoder.withIndent('  ').convert({'email': session.email, ...data}),
      );
    } on Exception {
      hasFailed = true;
    }
    if (!mounted) return;
    setState(() {
      _isBusy = false;
      _hasFailed = hasFailed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(words.account_data),
        const SizedBox(height: s8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(words.account_data_how, style: context.bodyText.muted),
        ),
        const SizedBox(height: s20),
        Wrap(
          spacing: s12,
          runSpacing: s12,
          children: [
            if (canSaveFiles)
              AppButton(
                label: words.download_data,
                look: ButtonLook.outline,
                onPressed: _isBusy ? null : _download,
              ),
            AppButton(
              label: words.delete_account,
              look: ButtonLook.outline,
              onPressed: () => deleteAccount(context.languageCode),
            ),
          ],
        ),
        if (_hasFailed) ...[
          const SizedBox(height: s12),
          Text(words.failure_advice, style: context.strongText),
        ],
      ],
    );
  }
}
