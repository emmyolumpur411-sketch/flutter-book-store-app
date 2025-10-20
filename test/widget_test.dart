// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:book_store/main.dart';

void main() {
  testWidgets('App loads splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BookStoreApp());
    await tester.pumpAndSettle();

    // Verify that splash screen loads with app name
    expect(find.text('BookStore Hub'), findsOneWidget);
    expect(find.text('Your gateway to endless stories'), findsOneWidget);

    // Wait for the timer to complete and navigate
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
