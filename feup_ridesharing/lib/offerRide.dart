import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

void openForm(BuildContext context) {
  // Initialize controllers
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController startLatitudeController = TextEditingController();
  final TextEditingController startLongitudeController = TextEditingController();
  final TextEditingController endLatitudeController = TextEditingController();
  final TextEditingController endLongitudeController = TextEditingController();
  final TextEditingController startCityController = TextEditingController();
  final TextEditingController endCityController = TextEditingController();
  final TextEditingController carPlateController = TextEditingController();
  final TextEditingController departureController = TextEditingController();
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
                  SizedBox(height: 10),
                  // Form field for capacity
                  TextField(
                    controller: capacityController,
                    decoration: InputDecoration(labelText: 'Capacity (must be a positive integer)'),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 10),
                  // Form field for current occupation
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
                  Text(
                    'NOTE: Latitude values must be between -90º and 90º, while Longitude values must be between -180º and 180º.',
                    style: TextStyle(color: Colors.red),
                  ),
                  Text(
                    'Please fill in all fields in order to submit.',
                    style: TextStyle(color: Colors.red),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          submitForm(context, capacityController,
                              startLatitudeController, startLongitudeController, endLatitudeController,
                              endLongitudeController, startCityController, endCityController, carPlateController,
                              departureController, fromFeupController);
                        },
                        child: Text('Submit'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Dispose controllers when the bottom sheet is closed

                          capacityController.dispose();
                          startLatitudeController.dispose();
                          startLongitudeController.dispose();
                          endLatitudeController.dispose();
                          endLongitudeController.dispose();
                          startCityController.dispose();
                          endCityController.dispose();
                          carPlateController.dispose();
                          departureController.dispose();
                          fromFeupController.dispose();
                          Navigator.pop(context); // Close the form
                        },
                        child: Text('Cancel'),
                      ),
                    ],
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
    TextEditingController capacityController,
    TextEditingController startLatitudeController,
    TextEditingController startLongitudeController,
    TextEditingController endLatitudeController,
    TextEditingController endLongitudeController,
    TextEditingController startCityController,
    TextEditingController endCityController,
    TextEditingController carPlateController,
    TextEditingController departureController,
    TextEditingController fromFeupController,
    ) async {
  // Check if any field is empty
  if (capacityController.text.isEmpty ||
      startLatitudeController.text.isEmpty ||
      startLongitudeController.text.isEmpty ||
      endLatitudeController.text.isEmpty ||
      endLongitudeController.text.isEmpty ||
      startCityController.text.isEmpty ||
      endCityController.text.isEmpty ||
      carPlateController.text.isEmpty ||
      departureController.text.isEmpty) {
    // Show error message or alert the user that all fields are required
    return;
  }

  // Validate capacity
  int capacity = int.parse(capacityController.text);
  if (capacity <= 0) {
    // Show error message or alert the user that capacity must be a positive integer
    return;
  }

  // Validate coordinates
  double startLatitude = double.parse(startLatitudeController.text);
  double startLongitude = double.parse(startLongitudeController.text);
  double endLatitude = double.parse(endLatitudeController.text);
  double endLongitude = double.parse(endLongitudeController.text);
  if (!isValidCoordinate(startLatitude, startLongitude) ||
      !isValidCoordinate(endLatitude, endLongitude)) {
    // Show error message or alert the user that coordinates are invalid
    return;
  }

  User? currentUser = FirebaseAuth.instance.currentUser;
  String? email = currentUser?.email;

  String? driver = currentUser?.displayName;
  String startCity = startCityController.text;
  String endCity = endCityController.text;
  String carPlate = carPlateController.text;
  String departure = departureController.text;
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

// Function to validate coordinates
bool isValidCoordinate(double latitude, double longitude) {
  if (latitude < -90 || latitude > 90) {
    // Latitude is out of range
    return false;
  }
  if (longitude < -180 || longitude > 180) {
    // Longitude is out of range
    return false;
  }
  // Coordinates are within valid ranges
  return true;
}

