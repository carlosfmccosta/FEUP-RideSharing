import 'package:feup_ridesharing/firebase_options.dart';
import 'package:feup_ridesharing/singn_in_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'database.dart';
import 'offerRide.dart';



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
        onPressed: () {
          openForm(context);
        },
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
