import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:feup_ridesharing/offerRide.dart'; // Import your offerRide.dart file
// Import other dependencies as needed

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

      // Verify the presence of the "Offer a Ride" headline
      expect(find.text('Offer a Ride'), findsOneWidget);

      // Verify the presence of labels and fields for the form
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

      // Verify the presence of the Submit and Cancel buttons
      expect(find.text('Submit'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('entering text into Driver TextField updates controller', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) {
        return ElevatedButton(
          onPressed: () {
            openForm(context); // Call openForm without passing controllers
          },
          child: Text('Open Form'),
        );
      })));

      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle();

      // Access the driver controller created by openForm
      final driverTextField = find.widgetWithText(TextField, 'Driver (Username)').first;
      await tester.enterText(driverTextField, 'JohnDoe');

      // Access the newly created driver controller directly
      final TextEditingController driverController = tester.widget<TextField>(driverTextField).controller!;

      expect(driverController.text, 'JohnDoe');
    });

    /*
    testWidgets('From FEUP Checkbox Test', (WidgetTester tester) async {
      // Build your widget
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Builder(builder: (BuildContext context) {
            return ElevatedButton(
              onPressed: () {
                openForm(context);
              },
              child: Text('Open Form'),
            );
          }),
        ),
      ));

      // Tap on the button to open the form
      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle();

      // Find the From FEUP checkbox by its associated text
      final fromFeupCheckbox = find.byWidgetPredicate((widget) {
        if (widget is Row) {
          final Row row = widget;
          return row.children.any((child) {
            if (child is Text && child.data == 'From FEUP?') {
              return true;
            }
            return false;
          });
        }
        return false;
      });

      // Verify that the From FEUP checkbox is initially present
      expect(fromFeupCheckbox, findsOneWidget);

      // Tap on the From FEUP checkbox to toggle its state
      await tester.tap(fromFeupCheckbox);
      await tester.pumpAndSettle();

      // Verify that the From FEUP checkbox is now checked
      expect(tester.widget<Checkbox>(fromFeupCheckbox).value, true);
    });

    testWidgets('tapping Submit calls submitForm with correct parameters', (WidgetTester tester) async {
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
      await tester.pumpAndSettle();

      final submitButton = find.text('Submit').first;
      await tester.tap(submitButton);
      await tester.pumpAndSettle();

      verify(submitForm(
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
      ));
    });
  */

  });
}
