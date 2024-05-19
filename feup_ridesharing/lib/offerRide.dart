import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

void openForm(BuildContext context) {
  // Initialize controllers
  final TextEditingController driverController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController occupationController = TextEditingController();
  final TextEditingController startLatitudeController = TextEditingController();
  final TextEditingController startLongitudeController = TextEditingController();
  final TextEditingController endLatitudeController = TextEditingController();
  final TextEditingController endLongitudeController = TextEditingController();
  final TextEditingController startCityController = TextEditingController();
  final TextEditingController endCityController = TextEditingController();
  final TextEditingController carPlateController = TextEditingController();
  final TextEditingController departureController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController arrivalController = TextEditingController();
  final TextEditingController fromFeupController = TextEditingController();

  bool isFromFeup = false; // Track the state of the checkbox

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Offer a Ride',
                    style: Theme.of(context).textTheme.headline6,
                  ),
                  SizedBox(height: 20),
                  // Form field for driver (username)
                  TextField(
                    controller: driverController,
                    decoration: InputDecoration(labelText: 'Driver (Username)'),
                  ),
                  SizedBox(height: 10),
                  // Form field for capacity
                  TextField(
                    controller: capacityController,
                    decoration: InputDecoration(labelText: 'Capacity'),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 10),
                  // Form field for current occupation
                  TextField(
                    controller: occupationController,
                    decoration: InputDecoration(labelText: 'Current Occupation'),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 10),
                  // Form fields for start coordinates
                  Text('Start Coordinates:'),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: startLatitudeController,
                          decoration: InputDecoration(labelText: 'Latitude'),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: startLongitudeController,
                          decoration: InputDecoration(labelText: 'Longitude'),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Form fields for end coordinates
                  Text('End Coordinates:'),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: endLatitudeController,
                          decoration: InputDecoration(labelText: 'Latitude'),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: endLongitudeController,
                          decoration: InputDecoration(labelText: 'Longitude'),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Form fields for start and end cities
                  TextField(
                    controller: startCityController,
                    decoration: InputDecoration(labelText: 'Start City'),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: endCityController,
                    decoration: InputDecoration(labelText: 'End City'),
                  ),
                  Row(
                    children: [
                      Text('From FEUP?'),
                      Checkbox(
                        value: isFromFeup,
                        onChanged: (value) {
                          setState(() {
                            isFromFeup = value!;
                            fromFeupController.text = value.toString();
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Form field for car plate
                  TextField(
                    controller: carPlateController,
                    decoration: InputDecoration(labelText: 'Car Plate'),
                  ),
                  SizedBox(height: 10),
                  // Form fields for departure, duration, and arrival
                  TextFormField(
                    controller: departureController,
                    readOnly: true,
                    decoration: InputDecoration(labelText: 'Departure'),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        TimeOfDay? timePicked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(DateTime.now()),
                        );
                        if (timePicked != null) {
                          setState(() {
                            departureController.text =
                            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')} ${timePicked.hour.toString().padLeft(2, '0')}:${timePicked.minute.toString().padLeft(2, '0')}:00';
                          });
                        }
                      }
                    },
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: durationController,
                    decoration: InputDecoration(labelText: 'Duration'),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: arrivalController,
                    readOnly: true,
                    decoration: InputDecoration(labelText: 'Arrival'),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        TimeOfDay? timePicked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(DateTime.now()),
                        );
                        if (timePicked != null) {
                          setState(() {
                            arrivalController.text =
                            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')} ${timePicked.hour.toString().padLeft(2, '0')}:${timePicked.minute.toString().padLeft(2, '0')}:00';
                          });
                        }
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      submitForm(context, driverController, capacityController,
                          startLatitudeController, startLongitudeController, endLatitudeController,
                          endLongitudeController, startCityController, endCityController, carPlateController,
                          departureController, durationController, arrivalController, fromFeupController);
                    },
                    child: Text('Submit'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Dispose controllers when the bottom sheet is closed
                      driverController.dispose();
                      capacityController.dispose();
                      occupationController.dispose();
                      startLatitudeController.dispose();
                      startLongitudeController.dispose();
                      endLatitudeController.dispose();
                      endLongitudeController.dispose();
                      startCityController.dispose();
                      endCityController.dispose();
                      carPlateController.dispose();
                      departureController.dispose();
                      durationController.dispose();
                      arrivalController.dispose();
                      fromFeupController.dispose();
                      Navigator.pop(context); // Close the form
                    },
                    child: Text('Cancel'),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

void submitForm(
    BuildContext context,
    TextEditingController driverController,
    TextEditingController capacityController,
    TextEditingController startLatitudeController,
    TextEditingController startLongitudeController,
    TextEditingController endLatitudeController,
    TextEditingController endLongitudeController,
    TextEditingController startCityController,
    TextEditingController endCityController,
    TextEditingController carPlateController,
    TextEditingController departureController,
    TextEditingController durationController,
    TextEditingController arrivalController,
    TextEditingController fromFeupController,
    ) async {
  User? currentUser = FirebaseAuth.instance.currentUser;
  String? email = currentUser?.email;

  String driver = driverController.text;
  int capacity = int.tryParse(capacityController.text) ?? 0;
  double startLatitude = double.tryParse(startLatitudeController.text) ?? 0.0;
  double startLongitude = double.tryParse(startLongitudeController.text) ?? 0.0;
  double endLatitude = double.tryParse(endLatitudeController.text) ?? 0.0;
  double endLongitude = double.tryParse(endLongitudeController.text) ?? 0.0;
  String startCity = startCityController.text;
  String endCity = endCityController.text;
  String carPlate = carPlateController.text;
  String departure = departureController.text;
  int duration = int.tryParse(durationController.text) ?? 0;
  String arrival = arrivalController.text;
  bool fromFeup = fromFeupController.text.isNotEmpty ? fromFeupController.text.toLowerCase() == 'true' : false;

  // Generate a unique ride ID
  String rideId = FirebaseDatabase.instance.ref().child('rides').push().key ?? '';

  // Create a reference to the Firebase database for rides
  DatabaseReference ridesRef = FirebaseDatabase.instance.ref().child('rides').child(rideId);
  List<String> passengers = [];

  // Create a data structure representing the ride information
  Map<String, dynamic> rideData = {
    'rideId': rideId,
    'driver': driver,
    'capacity': capacity,
    'current_ocupation': passengers.length,
    'start_latitude': startLatitude,
    'start_longitude': startLongitude,
    'end_latitude': endLatitude,
    'end_longitude': endLongitude,
    'start_city': startCity,
    'end_city': endCity,
    'car_plate': carPlate,
    'departure': departure,
    'arrival': arrival,
    'duration': duration,
    'fromFeup': fromFeup,
    'userEmail' : email,
    'passengers' : passengers
  };

  // Push the ride data to the Firebase database
  ridesRef.set(rideData).then((_) {
    // Data added successfully
    print('Ride data added to the database');
    Navigator.pop(context); // Close the form
  }).catchError((error) {
    // Error occurred while adding data
    print('Error adding ride data: $error');
    // You might want to show an error message to the user here
  });
}
