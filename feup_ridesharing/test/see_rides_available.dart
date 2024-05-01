import 'dart:ffi';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:feup_ridesharing/main.dart';
import 'package:feup_ridesharing/database.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';


@GenerateMocks([FirebaseDatabase])
class MockFirebaseDatabase extends Mock implements FirebaseDatabase {}

class MockDataSnapshot extends Mock implements DataSnapshot {}

class MockEvent extends Mock implements DatabaseEvent {}


void main() {
  test('Parsing data form the database', () {
    final mockDatabase = MockFirebaseDatabase();
    final mockSnapshot = MockDataSnapshot();

    final Map<dynamic,dynamic> mockData = {
      "ride1": {
        "arrival":"2024-04-22 15:20:02",
        "capacity":4,
        "car_plate":"AA11AA",
        "current_occupation":2,
        "departure": "2024-04-22 15:20:00",
        "driver": "teste5",
        "duration": 2,
        "end_city": "Lisboa",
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



    when(mockSnapshot.value).thenReturn(mockData);
    final databaseRef = mockDatabase.ref();
    when(databaseRef.onValue).thenAnswer((_) => Stream.fromIterable([MockEvent()]));


    final readRides = ReadRides();

    expect(readRides.allRides.length, mockData.length);
    expect(readRides.allRides[0]['driver'], mockData['ride1']['driver']);
    expect(readRides.allRides[1]['departure'], mockData['ride2']['departure']);

  });
}
