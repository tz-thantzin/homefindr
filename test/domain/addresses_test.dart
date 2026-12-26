import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/router/app_router.dart';
import 'package:homefindr/domain/models/city.dart';
import 'package:homefindr/domain/models/landing.dart';
import 'package:homefindr/domain/models/markup.dart';
import 'package:homefindr/domain/models/project_filters.dart';
import 'package:homefindr/domain/models/property.dart';
import 'package:homefindr/domain/models/property_filters.dart';
import 'package:homefindr/presentation/view_models/compare_view_model.dart';

void main() {
  group('an address in words', () {
    test('reads back every search that it can hold', () {
      const place = PropertyFilters(near: 'asok');
      for (final filters in [place, ...narrowerSearches(place, Currency.thb)]) {
        expect(readLanding(Deal.rent, landingSegments(filters)), filters);
      }
      expect(
        RoutePath.landing(place.copyWith(deal: Deal.sale, bedrooms: 0)),
        '/buy/bangkok/asok/studio',
      );
    });

    test('is refused when it says something else', () {
      expect(readLanding(Deal.rent, ['bangkok', 'asok', 'a-pool']), isNull);
      expect(readLanding(Deal.rent, ['bangkok', 'Asok']), isNull);
      expect(readLanding(Deal.rent, ['bangkok', 'a', 'studio', 'b']), isNull);
    });
  });

  test('signing in never leads to another site', () {
    expect(RoutePath.safeReturn('/rent?near=asok&max=20000'), '/rent?near=asok&max=20000');
    for (final address in [null, 'https://evil.example', '//evil.example', r'/\evil.example']) {
      expect(RoutePath.safeReturn(address), RoutePath.account);
    }
  });

  test('a comparison takes three homes, each once', () {
    expect(readComparedSlugs('a,b,a,<script>,c,d'), ['a', 'b', 'c']);
    expect(readComparedSlugs(null), isEmpty);
  });

  test('project filters keep only what they know', () {
    final filters = ProjectFilters.fromQuery('yangon', {'kind': 'castle', 'ready': 'later'});
    expect(filters.kind, isNull);
    expect(filters.toQuery(), {'city': 'yangon', 'ready': 'later'});
  });

  group('the words of the team', () {
    test('become headings, paragraphs and lists', () {
      final blocks = readMarkup('## One\n\nTwo\nthree\n\nFour\n- a\n- b');
      expect(blocks.map((block) => block.runtimeType), [
        MarkupHeading,
        MarkupParagraph,
        MarkupParagraph,
        MarkupList,
      ]);
      expect((blocks[1] as MarkupParagraph).lines, hasLength(2));
      expect((blocks[3] as MarkupList).items, hasLength(2));
    });

    test('may link to safe addresses only', () {
      final [line] =
          (readMarkup('See [us](https://a.example) or [it](javascript:alert)').single
                  as MarkupParagraph)
              .lines;
      expect(line.map((piece) => piece.href), [null, 'https://a.example', null, null]);
      expect(line.last.text, '[it](javascript:alert)');
    });
  });
}
