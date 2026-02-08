import 'package:flutter_test/flutter_test.dart';

import 'package:pong_game/main.dart';

void main() {
  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const PongApp());
  });
}
