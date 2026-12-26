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
import 'policy_links.dart';

/// First the email address, then the code that arrives there.
class SignInCard extends ConsumerStatefulWidget {
  const SignInCard({super.key, required this.next});

  /// Where to go once it worked.
  final String next;

  @override
  ConsumerState<SignInCard> createState() => _SignInCardState();
}

class _SignInCardState extends ConsumerState<SignInCard> {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _codePattern = RegExp(r'^\d{6}$');

  final TextEditingController _email = TextEditingController();
  final TextEditingController _code = TextEditingController();

  /// The address that a code went to. Null until then.
  String? _sentTo;
  SignInProblem? _problem;
  bool _isBusy = false;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _try(Future<void> Function() step) async {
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

  Future<void> _sendCode() => _try(() async {
    final email = _email.text.trim().toLowerCase();
    if (!_emailPattern.hasMatch(email)) throw const SignInRefused(SignInProblem.email);
    await ref.read(authRepositoryProvider).sendCode(email, languageCode: context.languageCode);
    _sentTo = email;
  });

  Future<void> _signIn(String email) => _try(() async {
    // Some mail apps copy a code with a space in the middle.
    final code = _code.text.replaceAll(RegExp(r'\s'), '');
    if (!_codePattern.hasMatch(code)) throw const SignInRefused(SignInProblem.wrong);
    final router = GoRouter.of(context);
    await ref.read(sessionProvider.notifier).signIn(email: email, code: code);
    router.go(widget.next);
  });

  void _startAgain() => setState(() {
    _sentTo = null;
    _problem = null;
    _email.clear();
    _code.clear();
  });

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final sentTo = _sentTo;
    final fault = switch (_problem) {
      final problem? => words.sign_in_problem(problem.name),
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
            Semantics(header: true, child: Text(words.sign_in_title, style: context.displayText)),
            const SizedBox(height: s8),
            Text(words.sign_in_how, style: context.bodyText.muted),
            const SizedBox(height: s24),
            ...sentTo == null ? _emailStep(fault) : _codeStep(sentTo, fault),
            const PolicyLinks(),
          ],
        ),
      ),
    );
  }

  List<Widget> _emailStep(String? fault) {
    final words = context.localization;
    return [
      AppTextField(
        key: const ValueKey('email'),
        label: words.account_email,
        controller: _email,
        fault: fault,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        maxLength: 254,
        onSubmitted: _sendCode,
      ),
      const SizedBox(height: s20),
      AppButton(
        label: _isBusy ? words.sending_code : words.send_code,
        look: ButtonLook.bronze,
        isWide: true,
        onPressed: _isBusy ? null : _sendCode,
      ),
      const SizedBox(height: s20),
      Text(words.account_privacy, style: context.smallText.muted),
    ];
  }

  List<Widget> _codeStep(String email, String? fault) {
    final words = context.localization;
    return [
      Semantics(liveRegion: true, child: Text(words.code_sent(email), style: context.bodyText)),
      const SizedBox(height: s20),
      AppTextField(
        key: const ValueKey('code'),
        label: words.sign_in_code,
        controller: _code,
        fault: fault,
        keyboardType: TextInputType.number,
        autofillHints: const [AutofillHints.oneTimeCode],
        maxLength: 12,
        isFocused: true,
        onSubmitted: () => _signIn(email),
      ),
      const SizedBox(height: s20),
      AppButton(
        label: _isBusy ? words.signing_in : words.sign_in,
        look: ButtonLook.bronze,
        isWide: true,
        onPressed: _isBusy ? null : () => _signIn(email),
      ),
      const SizedBox(height: s8),
      TextLink(words.other_email, isUnderlined: true, style: context.bodyText, onTap: _startAgain),
    ];
  }
}
