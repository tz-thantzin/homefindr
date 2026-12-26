import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/common/font_refresh.dart';

void main() {
  testWidgets('text gets the size of a font that arrives late', (tester) async {
    const text = Text('Homes to rent', style: TextStyle(fontFamily: 'Late', fontSize: 20));
    await tester.pumpWidget(
      const MaterialApp(
        home: FontRefresh(
          child: Column(
            children: [
              IntrinsicWidth(child: text),
              text,
            ],
          ),
        ),
      ),
    );
    final before = tester.getSize(find.byWidget(text).first);

    await tester.runAsync(() async {
      final bytes = await File('assets/fonts/Anuphan-Regular.ttf').readAsBytes();
      await (FontLoader('Late')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
    });
    await tester.pumpAndSettle();

    final wrapped = tester.getSize(find.byWidget(text).first);
    final bare = tester.getSize(find.byWidget(text).last);
    expect(wrapped.width, lessThan(before.width));
    expect(wrapped, bare);
  });
}
