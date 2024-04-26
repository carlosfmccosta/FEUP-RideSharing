import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../lib/offerRide.dart';

class MockBuildContext extends Mock implements BuildContext {}

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUser extends Mock implements User {}

class MockFirebaseDatabase extends Mock implements FirebaseDatabase {}

class MockDatabaseReference extends Mock implements DatabaseReference {}

void main() {
  group('openForm', () {
    testWidgets('openForm builds and shows modal bottom sheet', (WidgetTester tester) async {
      final mockContext = MockBuildContext();
      await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) {
        return ElevatedButton(
          onPressed: () {
            openForm(context);
          },
          child: Text('Open Form'),
        );
      })));

      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle(); // Wait for the bottom sheet to be fully displayed

      expect(find.byType(Text), findsWidgets);
      expect(find.byType(ElevatedButton), findsNWidgets(3)); // Alem de submit e cancel, o botão inicial é também contado
    });
  });

  /*
  group('submitForm', () {
    test('submitForm submits ride data to Firebase', () async {
      final mockContext = MockBuildContext();
      final mockFirebaseAuth = MockFirebaseAuth();
      final mockUser = MockUser();
      final mockFirebaseDatabase = MockFirebaseDatabase();
      final mockRidesRef = MockDatabaseReference();

      when(mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(mockUser.email).thenReturn('test@example.com');
      when(mockFirebaseDatabase.ref()).thenReturn(mockRidesRef);

      final driverController = TextEditingController(text: 'JohnDoe');
      final capacityController = TextEditingController(text: '4');
      final startLatitudeController = TextEditingController(text: '40.7128');
      final startLongitudeController = TextEditingController(text: '-74.0060');
      final endLatitudeController = TextEditingController(text: '34.0522');
      final endLongitudeController = TextEditingController(text: '-118.2437');
      final startCityController = TextEditingController(text: 'New York');
      final endCityController = TextEditingController(text: 'Los Angeles');
      final carPlateController = TextEditingController(text: 'ABC123');
      final departureController = TextEditingController(text: '2024-04-27 08:00:00');
      final durationController = TextEditingController(text: '5');
      final arrivalController = TextEditingController(text: '2024-04-27 13:00:00');
      final fromFeupController = TextEditingController(text: 'true');

      await submitForm(
        mockContext,
        driverController,
        capacityController,
        startLatitudeController,
        startLongitudeController,
        endLatitudeController,
        endLongitudeController,
        startCityController,
        endCityController,
        carPlateController,
        departureController,
        durationController,
        arrivalController,
        fromFeupController,
      );

      verify(mockRidesRef.child(any)).set(any);
    });
  });

   */
}


