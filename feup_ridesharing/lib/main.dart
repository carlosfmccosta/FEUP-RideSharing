import 'package:feup_ridesharing/firebase_options.dart';
import 'package:feup_ridesharing/singn_in_screen.dart';
import 'package:feup_ridesharing/user_info_screen.dart';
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
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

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
        home: SignInScreen(),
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
  const MyHomePage({Key? key, required User user})
      : _user = user,
        super(key: key);

  final User _user;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late User _user;

  @override
  void initState() {
    _user = widget._user;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      body: Column(
        children: [
          CustomAppBarTop(user: _user,), // Custom app bar goes here
          Expanded(
            child: ReadRides(), // Main content goes here
          ),
        ],
      ),
      bottomNavigationBar: NewBottomBar(),
    );
  }
}

/*
class CustomAppBarBottom extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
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

            },
            icon: Icon(Icons.message), // Example icon
            color: Colors.black, // Set desired color for icon
          ),
        ],
      ),
    );
  }
}
*/

class MyAppState extends ChangeNotifier {}



class CustomAppBarTop extends StatelessWidget {
  const CustomAppBarTop({Key? key, required User user})
      : _user = user,
        super(key: key);

  final User _user;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey.withOpacity(0.6),
            Colors.grey.withOpacity(0.7)
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 10.0), // Adjust the padding here
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side of the app bar (profile pic)
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => UserInfoScreen(user: _user)));
          }, icon: Icon(Icons.account_circle, size: 40.0,), color: Colors.white),
          // Right side of the app bar (other elements)
        ],
      ),
    );
  }
}


class NewBottomBar extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey.withOpacity(0.6),
            Colors.grey.withOpacity(0.7) // Light purple with opacity// Solid light purple
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 10.0), // Adjust the padding here
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: (){

          }, icon: Icon(Icons.message, size: 40,), color: Colors.white,),
          IconButton(onPressed: (){
            openForm(context);
          }, icon: Icon(Icons.add_box, size: 45,), color: Colors.white,)
        ],
      ),
    );
  }
}


class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Your profile page UI goes here
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      appBar: AppBar(title: Text('Profile', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),), centerTitle: true,backgroundColor: Color(0xFF555481), leading: IconButton(icon: Icon(Icons.arrow_back_ios_sharp), color: Colors.white, onPressed: (){Navigator.pop(context);},),),
      bottomNavigationBar: NewBottomBar(),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(''), // Aqui a imagem dde utilizador
            ),
            SizedBox(height: 20),
            Text(
              'Username Here',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Small Description Here',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20),
            Divider(color: Colors.white),
            ListTile(
              leading: Icon(Icons.email, color: Colors.white),
              title: Text(
                'Email Here',
                style: TextStyle(color: Colors.white),
              ),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.white),
              title: Text(
                'Phone Number Here',
                style: TextStyle(color: Colors.white),
              ),
            ),
            ListTile(
              leading: Icon(Icons.car_crash, color: Colors.white),
              title: Text(
                'Number of Rides Here',
                style: TextStyle(color: Colors.white),
              ),
            ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {
            //codigo para editar profile
          },
          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF35345D), foregroundColor: Colors.white),
          child: Text('Edit Profile'),)
          ],
        ),
      ),
    );
  }
}