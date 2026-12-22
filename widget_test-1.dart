import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat/main.dart';

void main() {
  testWidgets('Mini Chat app displays successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    expect(find.text('Mini Chat'), findsOneWidget);
    expect(find.text('Good morning!'), findsOneWidget);
    expect(find.text('How are you?'), findsOneWidget);
    expect(find.text('Type a message...'), findsOneWidget);
    expect(find.text('Send'), findsOneWidget);
  });

  testWidgets('User can send a message',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Type a message...'), findsOneWidget);
  });

  testWidgets('Empty messages are not sent',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(find.text('   '), findsNothing);
  });
}
