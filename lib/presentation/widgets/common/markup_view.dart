import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../domain/models/markup.dart';
import '../../extensions/navigation.dart';

/// Shows what the team wrote, with its headings, lists and links.
class MarkupView extends StatelessWidget {
  const MarkupView(this.source, {super.key});

  final String source;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, block) in readMarkup(source).indexed)
          Padding(
            padding: EdgeInsets.only(
              top: switch (block) {
                _ when index == 0 => 0,
                MarkupHeading() => s32,
                _ => s12,
              },
            ),
            child: switch (block) {
              MarkupHeading(:final pieces) => Semantics(
                header: true,
                child: _Line(pieces, style: context.titleText.copyWith(fontWeight: semiBold)),
              ),
              MarkupParagraph(:final lines) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [for (final line in lines) _Line(line)],
              ),
              MarkupList(:final items) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: s6,
                children: [
                  for (final item in items)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: s20,
                          child: Text('•', style: context.bodyText),
                        ),
                        Expanded(child: _Line(item)),
                      ],
                    ),
                ],
              ),
            },
          ),
      ],
    );
  }
}

class _Line extends StatefulWidget {
  const _Line(this.pieces, {this.style});

  final List<MarkupPiece> pieces;
  final TextStyle? style;

  @override
  State<_Line> createState() => _LineState();
}

class _LineState extends State<_Line> {
  final List<TapGestureRecognizer> _links = [];

  void _disposeLinks() {
    for (final link in _links) {
      link.dispose();
    }
    _links.clear();
  }

  @override
  void dispose() {
    _disposeLinks();
    super.dispose();
  }

  TextSpan _spanOf(MarkupPiece piece) {
    final (:text, :isBold, :href) = piece;
    if (href == null) {
      return TextSpan(
        text: text,
        style: isBold ? const TextStyle(fontWeight: semiBold) : null,
      );
    }
    final link = TapGestureRecognizer()..onTap = () => context.followLink(href);
    _links.add(link);
    return TextSpan(
      text: text,
      style: const TextStyle(decoration: TextDecoration.underline),
      recognizer: link,
    );
  }

  @override
  Widget build(BuildContext context) {
    _disposeLinks();
    return Text.rich(
      TextSpan(children: widget.pieces.map(_spanOf).toList()),
      style: widget.style ?? context.bodyText,
    );
  }
}
