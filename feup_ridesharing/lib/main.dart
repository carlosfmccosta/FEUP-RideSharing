import 'package:english_words/english_words.dart';
import 'package:feup_ridesharing/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'database.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
        home: MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  void _openForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create a Ride',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 20),
              // Form field for driver (username)
              TextField(
                decoration: InputDecoration(labelText: 'Driver (Username)'),
              ),
              SizedBox(height: 10),
              // Form field for capacity
              TextField(
                decoration: InputDecoration(labelText: 'Capacity'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10),
              // Form field for current occupation
              TextField(
                decoration: InputDecoration(labelText: 'Current Occupation'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10),
              // Form fields for start and end coordinates
              Text('Start Coordinates:'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(labelText: 'Latitude'),
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(labelText: 'Longitude'),
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('End Coordinates:'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(labelText: 'Latitude'),
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(labelText: 'Longitude'),
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              // Form fields for start and end cities
              TextField(
                decoration: InputDecoration(labelText: 'Start City'),
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(labelText: 'End City'),
              ),
              SizedBox(height: 10),
              // Form field for car plate
              TextField(
                decoration: InputDecoration(labelText: 'Car Plate'),
              ),
              SizedBox(height: 10),
              // Form fields for departure, duration, and arrival
              TextField(
                decoration: InputDecoration(labelText: 'Departure (YYYY-MM-DD HH:MM:SS)'),
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(labelText: 'Duration (HH:MM:SS)'),
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(labelText: 'Arrival (YYYY-MM-DD HH:MM:SS)'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Handle form submission here
                  Navigator.pop(context); // Close the form
                },
                child: Text('Submit'),
              ),
              ElevatedButton(
                onPressed: () {
                  // Handle form submission here
                  Navigator.pop(context); // Close the form
                },
                child: Text('Cancel'),
              ),
            ],
          ),
        );
      },
    );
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

