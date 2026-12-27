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

/// Data export and account deletion.
class AccountDataSection extends ConsumerStatefulWidget {
  const AccountDataSection({super.key});

  @override
  ConsumerState<AccountDataSection> createState() => _AccountDataSectionState();
}

class _AccountDataSectionState extends ConsumerState<AccountDataSection> {
  static const String _fileName = 'next-key-data.json';

  bool _isDownloading = false;
  bool _hasFailed = false;

  Future<void> _download() async {
    final session = ref.read(sessionProvider);
    if (session == null) return;
    setState(() {
      _isDownloading = true;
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
      _isDownloading = false;
      _hasFailed = hasFailed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.account_data),
        const SizedBox(height: s8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(l10n.account_data_how, style: context.bodyText.muted),
        ),
        const SizedBox(height: s20),
        Wrap(
          spacing: s12,
          runSpacing: s12,
          children: [
            if (canSaveFiles)
              AppButton(
                label: l10n.download_data,
                look: ButtonLook.outline,
                onPressed: _isDownloading ? null : _download,
              ),
            AppButton(
              label: l10n.delete_account,
              look: ButtonLook.outline,
              onPressed: () => deleteAccount(context.languageCode),
            ),
          ],
        ),
        if (_hasFailed) ...[
          const SizedBox(height: s12),
          Text(l10n.failure_advice, style: context.strongText),
        ],
      ],
    );
  }
}
