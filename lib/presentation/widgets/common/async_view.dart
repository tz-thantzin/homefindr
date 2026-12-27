import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'page_parts.dart';

/// Renders an [AsyncValue]: data, placeholder while loading, or an error with a retry button.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.onRetry,
    required this.builder,
    this.placeholder = const SizedBox.shrink(),
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T value) builder;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    return switch (value) {
      AsyncValue(:final value?) => builder(value),
      AsyncValue(hasError: true, isLoading: false) => Notice.failure(context, onRetry: onRetry),
      _ => placeholder,
    };
  }
}
