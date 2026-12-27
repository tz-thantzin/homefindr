import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/api_providers.dart';
import '../../../core/providers/session_provider.dart';
import '../../../domain/models/session.dart';
import '../common/app_button.dart';
import '../common/app_text_field.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';
import 'policy_links.dart';

/// Two-step sign-in: email address first, then the emailed code.
class SignInCard extends ConsumerStatefulWidget {
  const SignInCard({super.key, required this.next});

  /// Where to go after signing in.
  final String next;

  @override
  ConsumerState<SignInCard> createState() => _SignInCardState();
}

class _SignInCardState extends ConsumerState<SignInCard> {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _codePattern = RegExp(r'^\d{6}$');

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  /// Address the code was sent to. Null while on the first step.
  String? _sentTo;
  SignInProblem? _problem;
  bool _isBusy = false;

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submit(Future<void> Function() step) async {
    if (_isBusy) return;
    setState(() {
      _isBusy = true;
      _problem = null;
    });
    SignInProblem? problem;
    try {
      await step();
    } on SignInRefused catch (refusal) {
      problem = refusal.problem;
    }
    if (!mounted) return;
    setState(() {
      _isBusy = false;
      _problem = problem;
    });
  }

  Future<void> _sendCode() => _submit(() async {
    final email = _emailController.text.trim().toLowerCase();
    if (!_emailPattern.hasMatch(email)) throw const SignInRefused(SignInProblem.email);
    await ref.read(authRepositoryProvider).sendCode(email, languageCode: context.languageCode);
    _sentTo = email;
  });

  Future<void> _signIn(String email) => _submit(() async {
    // Some mail apps insert a space when copying the code.
    final code = _codeController.text.replaceAll(RegExp(r'\s'), '');
    if (!_codePattern.hasMatch(code)) throw const SignInRefused(SignInProblem.wrong);
    final router = GoRouter.of(context);
    await ref.read(sessionProvider.notifier).signIn(email: email, code: code);
    router.go(widget.next);
  });

  void _reset() => setState(() {
    _sentTo = null;
    _problem = null;
    _emailController.clear();
    _codeController.clear();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final sentTo = _sentTo;
    final errorText = switch (_problem) {
      final problem? => l10n.sign_in_problem(problem.name),
      null => null,
    };

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 448),
      child: Panel(
        radius: kRadiusSheet,
        padding: EdgeInsets.all(context.isMobile ? s20 : s32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageTitle(l10n.sign_in_title),
            const SizedBox(height: s8),
            Text(l10n.sign_in_how, style: context.bodyText.muted),
            const SizedBox(height: s24),
            if (sentTo == null)
              _EmailStep(
                controller: _emailController,
                errorText: errorText,
                isBusy: _isBusy,
                onSubmitted: _sendCode,
              )
            else
              _CodeStep(
                email: sentTo,
                controller: _codeController,
                errorText: errorText,
                isBusy: _isBusy,
                onSubmitted: () => _signIn(sentTo),
                onChangeEmail: _reset,
              ),
            const PolicyLinks(),
          ],
        ),
      ),
    );
  }
}

class _EmailStep extends StatelessWidget {
  const _EmailStep({
    required this.controller,
    required this.errorText,
    required this.isBusy,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool isBusy;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: l10n.account_email,
          controller: controller,
          fault: errorText,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          maxLength: 254,
          onSubmitted: onSubmitted,
        ),
        const SizedBox(height: s20),
        AppButton(
          label: isBusy ? l10n.sending_code : l10n.send_code,
          look: ButtonLook.bronze,
          isWide: true,
          onPressed: isBusy ? null : onSubmitted,
        ),
        const SizedBox(height: s20),
        Text(l10n.account_privacy, style: context.smallText.muted),
      ],
    );
  }
}

class _CodeStep extends StatelessWidget {
  const _CodeStep({
    required this.email,
    required this.controller,
    required this.errorText,
    required this.isBusy,
    required this.onSubmitted,
    required this.onChangeEmail,
  });

  final String email;
  final TextEditingController controller;
  final String? errorText;
  final bool isBusy;
  final VoidCallback onSubmitted;
  final VoidCallback onChangeEmail;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(liveRegion: true, child: Text(l10n.code_sent(email), style: context.bodyText)),
        const SizedBox(height: s20),
        AppTextField(
          label: l10n.sign_in_code,
          controller: controller,
          fault: errorText,
          keyboardType: TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          maxLength: 12,
          isFocused: true,
          onSubmitted: onSubmitted,
        ),
        const SizedBox(height: s20),
        AppButton(
          label: isBusy ? l10n.signing_in : l10n.sign_in,
          look: ButtonLook.bronze,
          isWide: true,
          onPressed: isBusy ? null : onSubmitted,
        ),
        const SizedBox(height: s8),
        TextLink(
          l10n.other_email,
          isUnderlined: true,
          style: context.bodyText,
          onTap: onChangeEmail,
        ),
      ],
    );
  }
}
