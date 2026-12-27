import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';

/// Text field with a label above and an error message below.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.fault,
    this.hint,
    this.keyboardType,
    this.autofillHints,
    this.maxLength,
    this.isFocused = false,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;

  /// Error message, or null if the input is fine.
  final String? fault;
  final String? hint;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final int? maxLength;

  /// Focuses the field as soon as it appears.
  final bool isFocused;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final (fault, hint) = (this.fault, this.hint);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Text(label, style: context.smallStrongText)),
        const SizedBox(height: s6),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            autofocus: isFocused,
            keyboardType: keyboardType,
            autofillHints: autofillHints,
            maxLength: maxLength,
            style: context.bodyText,
            // Only used for the red border. The message is drawn below in our own style.
            decoration: InputDecoration(
              counterText: '',
              error: fault == null ? null : const SizedBox.shrink(),
            ),
            onSubmitted: (_) => onSubmitted?.call(),
          ),
        ),
        if (fault != null)
          Semantics(liveRegion: true, child: Text(fault, style: context.smallStrongText)),
        if (hint != null) ...[
          const SizedBox(height: s4),
          Text(hint, style: context.smallText.muted),
        ],
      ],
    );
  }
}
