import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/map/network_map.dart';
import 'package:homefindr/presentation/widgets/map/network_painter.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);

  /// Opens the front page with the train map in the middle of the screen.
  Future<Finder> showMap(WidgetTester tester, {String size = 'desktop'}) async {
    await pumpApp(tester, api: FakeApi(), size: screens[size]!);
    final map = find.byType(NetworkMap);
    await tester.scrollUntilVisible(map, 400, scrollable: find.byType(Scrollable).first);
    await Scrollable.ensureVisible(tester.element(map), alignment: 0.5);
    await tester.pumpAndSettle();
    return map;
  }

  /// What part of the network the drawing shows.
  Object viewIn(WidgetTester tester) {
    final paints = tester.widgetList<CustomPaint>(
      find.descendant(of: find.byType(NetworkMap), matching: find.byType(CustomPaint)),
    );
    return paints.map((paint) => paint.painter).whereType<NetworkPainter>().first.view;
  }

  testWidgets('the button goes near the stop and back to the whole network', (tester) async {
    await showMap(tester);
    final whole = viewIn(tester);
    await tester.tap(find.text('Look closer'));
    await tester.pumpAndSettle();
    expect(viewIn(tester), isNot(whole));
    await tester.tap(find.text('Show every line'));
    await tester.pumpAndSettle();
    expect(viewIn(tester), whole);
  });

  testWidgets('a drag moves the map once it is near', (tester) async {
    final map = await showMap(tester);
    await tester.tap(find.text('Look closer'));
    await tester.pumpAndSettle();
    final near = viewIn(tester);
    await tester.drag(map, const Offset(80, 30), kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(viewIn(tester), isNot(near));
  });

  testWidgets('two fingers zoom', (tester) async {
    final map = await showMap(tester, size: 'phone');
    final whole = viewIn(tester);
    final middle = tester.getCenter(map);
    final one = await tester.startGesture(middle - const Offset(20, 0));
    final other = await tester.startGesture(middle + const Offset(20, 0), pointer: 7);
    await one.moveBy(const Offset(-60, 0));
    await other.moveBy(const Offset(60, 0));
    await tester.pump();
    await one.up();
    await other.up();
    await tester.pumpAndSettle();
    expect(viewIn(tester), isNot(whole));
  });

  testWidgets('Control and the wheel zoom, and the wheel alone scrolls the page', (tester) async {
    final map = await showMap(tester);
    final whole = viewIn(tester);
    final mouse = TestPointer(1, PointerDeviceKind.mouse)..hover(tester.getCenter(map));

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, -200)));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    final near = viewIn(tester);
    expect(near, isNot(whole));

    final before = tester.getCenter(map);
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 60)));
    await tester.pumpAndSettle();
    expect(viewIn(tester), near);
    expect(tester.getCenter(map), isNot(before));
  });
}
