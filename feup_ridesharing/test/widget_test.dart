
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:feup_ridesharing/main.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([User])
class MockUser extends Mock implements User {}

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final mockUser = MockUser();
    await tester.pumpWidget(MyApp(user: mockUser )); //const

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
