import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/constants/constant_motion.dart';
import 'package:homefindr/presentation/widgets/common/glide.dart';

void main() {
  const height = 100.0;
  final controller = GlideController();

  Widget listOf(List<String> ids, {bool isStill = false}) => MediaQuery(
    data: MediaQueryData(size: const Size(800, 600), disableAnimations: isStill),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: ListView(
        children: [
          for (final id in ids)
            Glide(
              key: ValueKey(id),
              controller: controller,
              id: id,
              child: SizedBox(key: ValueKey('card $id'), height: height),
            ),
        ],
      ),
    ),
  );

  RenderGlide glideOf(WidgetTester tester, String id) => tester
      .element(find.byKey(ValueKey('card $id')))
      .findAncestorRenderObjectOfType<RenderGlide>()!;

  /// Where the eye sees a card, which is not where the list has put it.
  double seenAt(WidgetTester tester, String id) => glideOf(tester, id).shownAt.dy;

  /// How much of a card can be seen.
  double shareOf(WidgetTester tester, String id) => tester
      .widget<FadeTransition>(
        find.ancestor(of: find.byKey(ValueKey('card $id')), matching: find.byType(FadeTransition)),
      )
      .opacity
      .value;

  testWidgets('cards start where they were and end where they belong', (tester) async {
    await tester.pumpWidget(listOf(['a', 'b', 'c']));
    controller.noteOrderChange();
    await tester.pumpWidget(listOf(['c', 'b', 'a']));
    expect(seenAt(tester, 'a'), closeTo(0, 0.01));
    expect(seenAt(tester, 'c'), closeTo(200, 0.01));

    await tester.pump(kMotionTravel ~/ 4);
    expect(seenAt(tester, 'a'), inExclusiveRange(0, 200));
    await tester.pumpAndSettle();
    expect(seenAt(tester, 'a'), 200);
    expect(seenAt(tester, 'c'), 0);
  });

  testWidgets('a card that turns round starts from where the eye saw it', (tester) async {
    await tester.pumpWidget(listOf(['a', 'b', 'c']));
    controller.noteOrderChange();
    await tester.pumpWidget(listOf(['c', 'b', 'a']));
    await tester.pump(kMotionTravel ~/ 4);
    final halfway = seenAt(tester, 'a');
    controller.noteOrderChange();
    await tester.pumpWidget(listOf(['a', 'b', 'c']));
    expect(seenAt(tester, 'a'), closeTo(halfway, 0.01));
    await tester.pumpAndSettle();
    expect(seenAt(tester, 'a'), 0);
  });

  testWidgets('a new card fades in where it stands', (tester) async {
    await tester.pumpWidget(listOf(['a']));
    expect(shareOf(tester, 'a'), 1);
    controller.noteOrderChange();
    await tester.pumpWidget(listOf(['b', 'a']));
    expect(shareOf(tester, 'b'), 0);
    expect(shareOf(tester, 'a'), 1);
    await tester.pumpAndSettle();
    expect(shareOf(tester, 'b'), 1);
  });

  testWidgets('nothing moves for someone who asked for less motion', (tester) async {
    await tester.pumpWidget(listOf(['a', 'b'], isStill: true));
    controller.noteOrderChange();
    await tester.pumpWidget(listOf(['b', 'a'], isStill: true));
    expect(seenAt(tester, 'a'), height);
  });
}
