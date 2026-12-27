/// A run of text with one style. Links have an `href`.
typedef MarkupPiece = ({String text, bool isBold, String? href});

/// A block of team-written content.
sealed class MarkupBlock {
  const MarkupBlock();
}

class MarkupHeading extends MarkupBlock {
  const MarkupHeading(this.pieces);

  final List<MarkupPiece> pieces;
}

class MarkupParagraph extends MarkupBlock {
  const MarkupParagraph(this.lines);

  final List<List<MarkupPiece>> lines;
}

class MarkupList extends MarkupBlock {
  const MarkupList(this.items);

  final List<List<MarkupPiece>> items;
}

final RegExp _mark = RegExp(r'\*\*(.+?)\*\*|\[([^\]]+)\]\(([^)\s]+)\)');
final RegExp _safe = RegExp(r'^(https://|mailto:|tel:|/(?!/))');
final RegExp _heading = RegExp(r'^#{1,6}\s+');
final RegExp _item = RegExp(r'^[-*•]\s+');

/// Parses the small Markdown subset the admin app supports: `## heading`, `- list`, `**bold**` and
/// `[link](https://…)`. A blank line starts a new paragraph.
List<MarkupBlock> readMarkup(String source) {
  final blocks = <MarkupBlock>[];
  var isNew = true;
  for (final line in source.split('\n').map((line) => line.trim())) {
    if (line.isEmpty) {
      isNew = true;
      continue;
    }
    if (_heading.hasMatch(line)) {
      blocks.add(MarkupHeading(_readPieces(line.replaceFirst(_heading, ''))));
      isNew = true;
      continue;
    }
    if (_item.hasMatch(line)) {
      final item = _readPieces(line.replaceFirst(_item, ''));
      if (blocks.lastOrNull case MarkupList(:final items)) {
        items.add(item);
      } else {
        blocks.add(MarkupList([item]));
      }
    } else if (blocks.lastOrNull case MarkupParagraph(:final lines) when !isNew) {
      lines.add(_readPieces(line));
    } else {
      blocks.add(MarkupParagraph([_readPieces(line)]));
    }
    isNew = false;
  }
  return blocks;
}

List<MarkupPiece> _readPieces(String line) {
  MarkupPiece plain(String text) => (text: text, isBold: false, href: null);
  final pieces = <MarkupPiece>[];
  var end = 0;
  for (final match in _mark.allMatches(line)) {
    if (match.start > end) pieces.add(plain(line.substring(end, match.start)));
    final (bold, text, href) = (match[1], match[2], match[3]);
    pieces.add(switch ((bold, text, href)) {
      (final bold?, _, _) => (text: bold, isBold: true, href: null),
      (_, final text?, final href?) when _safe.hasMatch(href) => (
        text: text,
        isBold: false,
        href: href,
      ),
      _ => plain(match[0]!),
    });
    end = match.end;
  }
  if (end < line.length) pieces.add(plain(line.substring(end)));
  return pieces;
}
