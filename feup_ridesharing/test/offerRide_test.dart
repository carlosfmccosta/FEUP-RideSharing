import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:feup_ridesharing/offerRide.dart';

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late TextEditingController driverController;
  late TextEditingController capacityController;
  late TextEditingController startLatitudeController;
  late TextEditingController startLongitudeController;
  late TextEditingController endLatitudeController;
  late TextEditingController endLongitudeController;
  late TextEditingController startCityController;
  late TextEditingController endCityController;
  late TextEditingController carPlateController;
  late TextEditingController departureController;
  late TextEditingController durationController;
  late TextEditingController arrivalController;
  late TextEditingController fromFeupController;

  setUp(() {
    driverController = TextEditingController();
    capacityController = TextEditingController();
    startLatitudeController = TextEditingController();
    startLongitudeController = TextEditingController();
    endLatitudeController = TextEditingController();
    endLongitudeController = TextEditingController();
    startCityController = TextEditingController();
    endCityController = TextEditingController();
    carPlateController = TextEditingController();
    departureController = TextEditingController();
    durationController = TextEditingController();
    arrivalController = TextEditingController();
    fromFeupController = TextEditingController();
  });

  group('openForm', () {
    testWidgets('openForm builds and shows modal bottom sheet', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Builder(builder: (context) {
          return ElevatedButton(
            onPressed: () {
              openForm(context);
            },
            child: Text('Open Form'),
          );
        }),
      ));

      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle();

      expect(find.text('Offer a Ride'), findsOneWidget);

      expect(find.text('Driver (Username)'), findsOneWidget);
      expect(find.text('Capacity'), findsOneWidget);
      expect(find.text('Current Occupation'), findsOneWidget);
      expect(find.text('Start Coordinates:'), findsOneWidget);
      expect(find.text('End Coordinates:'), findsOneWidget);
      expect(find.text('Latitude'), findsNWidgets(2));
      expect(find.text('Longitude'), findsNWidgets(2));
      expect(find.text('Start City'), findsOneWidget);
      expect(find.text('End City'), findsOneWidget);
      expect(find.text('From FEUP?'), findsOneWidget);
      expect(find.text('Car Plate'), findsOneWidget);
      expect(find.text('Departure (YYYY-MM-DD HH:MM:SS)'), findsOneWidget);
      expect(find.text('Duration'), findsOneWidget);
      expect(find.text('Arrival (YYYY-MM-DD HH:MM:SS)'), findsOneWidget);

      expect(find.text('Submit'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('entering text into Driver TextField updates controller', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) {
        return ElevatedButton(
          onPressed: () {
            openForm(context);
          },
          child: Text('Open Form'),
        );
      })));

      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle();

      final driverTextField = find.widgetWithText(TextField, 'Driver (Username)').first;
      await tester.enterText(driverTextField, 'JohnDoe');

      final TextEditingController driverController = tester.widget<TextField>(driverTextField).controller!;

      expect(driverController.text, 'JohnDoe');
    });
  });
}
