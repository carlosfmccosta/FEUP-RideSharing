import 'dart:ffi';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:feup_ridesharing/main.dart';
import 'package:feup_ridesharing/database.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_core_platform_interface/firebase_core_platform_interface.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:google_sign_in_mocks/google_sign_in_mocks.dart';
import 'package:firebase_database_mocks/firebase_database_mocks.dart';





void main() {
  group('ReadRides Widget Tests', () {
    late MockFirebaseDatabase mockDatabase;

    setUp(() {
      mockDatabase = MockFirebaseDatabase();
    });
    testWidgets('Widget test with mock data', (WidgetTester tester) async {

      FirebaseDatabase firebaseDatabase;

      const mockData = {
        "ride1": {
          "arrival":"2024-04-22 15:20:02",
          "capacity":4,
          "car_plate":"AA11AA",
          "current_occupation":2,
          "departure": "2024-04-22 15:20:00",
          "driver": "Gandalf",
          "duration": 2,
          "end_city": "Gondor",
          "end_latitude": 2,
          "end_longitude": 2,
          "fromFeup": false,
          "start_latitude":1,
          "start_longitude":1,
          "userEmail":"teste@teste.com",
        },
        "ride2": {
          "arrival":"2024-04-22 15:20:02",
          "capacity":3,
          "car_plate":"BB55RR",
          "current_occupation":2,
          "departure": "2024-04-22 15:20:00",
          "driver": "Frodo",
          "duration": 2,
          "end_city": "Mordor",
          "end_latitude": 2,
          "end_longitude": 2,
          "fromFeup": true,
          "start_latitude":1,
          "start_longitude":1,
          "userEmail":"teste@teste.com",
        },
      };
      final DatabaseReference mockDatabaseReference = mockDatabase.reference();
      when(mockDatabaseReference.child('rides')).thenReturn(MockDatabaseReference.child('rides'));
      when(mockDatabaseReference.child('rides').onValue).thenAnswer((_) {
        final event = MockDataSnapshot();
        when(event.value).thenReturn(mockData);
        return Stream.fromIterable([event]);
      });
      await tester.pumpWidget(ReadRides(mockDatabase));
      expect(find.text('All Rides:'), findsOneWidget);
    });
  });
}
