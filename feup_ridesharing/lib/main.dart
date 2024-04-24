import 'package:feup_ridesharing/firebase_options.dart';
import 'package:feup_ridesharing/singn_in_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'database.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final user = FirebaseAuth.instance.currentUser;
  runApp(MyApp(user: user));
}

class MyApp extends StatelessWidget {
  final User? user;
  const MyApp({Key? key, required this.user}) :super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: user != null ? MyHomePage() : SignInScreen(),
      ),
    );
  }
}

/*
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterFire Samples',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: SignInScreen(),
    );
  }
}
*/

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {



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

  @override
  void dispose() {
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
    super.dispose();
  }

  void _openForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column (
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
                    value: fromFeupController.text.isNotEmpty ? fromFeupController.text.toLowerCase() == 'true' : false,
                    onChanged: (value) {
                      setState(() {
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
              TextField(
                controller: departureController,
                decoration: InputDecoration(labelText: 'Departure (YYYY-MM-DD HH:MM:SS)'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: durationController,
                decoration: InputDecoration(labelText: 'Duration'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10),
              TextField(
                controller: arrivalController,
                decoration: InputDecoration(labelText: 'Arrival (YYYY-MM-DD HH:MM:SS)'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: Text('Submit'),
              ),
              ElevatedButton(
                onPressed: () {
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
  }


  void _submitForm() {
    String driver = driverController.text;
    int capacity = int.tryParse(capacityController.text) ?? 0;
    int occupation = int.tryParse(occupationController.text) ?? 0;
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


    int rideId = DateTime.now().millisecondsSinceEpoch;

    // Create a reference to the Firebase database
    DatabaseReference ridesRef = FirebaseDatabase.instance.reference().child('rides');

    // Create a data structure representing the ride information
    Map<String, dynamic> rideData = {
      'driver': driver,
      'capacity': capacity,
      'current_ocupation': occupation,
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
    };

    // Push the ride data to the Firebase database
    ridesRef.child(rideId.toString()).set(rideData).then((_) {
      // Data added successfully
      print('Ride data added to the database');
    }).catchError((error) {
      // Error occurred while adding data
      print('Error adding ride data: $error');
    });

    Navigator.pop(context);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      body: Column(
        children: [
          CustomAppBarTop(), // Custom app bar goes here
          Expanded(
            child: ReadRides(), // Main content goes here
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: CustomAppBarBottom(),
    );
  }
}

class CustomAppBarBottom extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black,
            Colors.grey.withOpacity(0.7), // Light purple with opacity// Solid light purple
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 16.0), // Adjust the padding here
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              // Add onPressed callback for any actions on the right side
            },
            icon: Icon(Icons.message), // Example icon
            color: Colors.white, // Set desired color for icon
          ),
        ],
      ),
    );
  }
}


class MyAppState extends ChangeNotifier {

}



class CustomAppBarTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black,
            Colors.grey.withOpacity(0.7), // Light purple with opacity// Solid light purple
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 16.0), // Adjust the padding here
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side of the app bar (profile pic)
          CircleAvatar(
          ),
          // Right side of the app bar (other elements)
          IconButton(
            onPressed: () {
              // Add onPressed callback for any actions on the right side
            },
            icon: Icon(Icons.settings), // Example icon
            color: Colors.white, // Set desired color for icon
          ),
        ],
      ),
    );
  }
}
