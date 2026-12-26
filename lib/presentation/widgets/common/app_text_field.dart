import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';

/// A field to write in, with its name above it and what is wrong with the answer below.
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

  /// What is wrong, and how to put it right.
  final String? fault;
  final String? hint;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final int? maxLength;

  /// Takes the keyboard as soon as it appears.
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
            // The error has a place of its own below, in the same size as every other note.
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
