import 'package:feup_ridesharing/firebase_options.dart';
import 'package:feup_ridesharing/singn_in_screen.dart';
import 'package:feup_ridesharing/user_info_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_tile_caching/flutter_map_tile_caching.dart';
import 'database.dart';
import 'offerRide.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.instance.requestPermission();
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


class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required User user})
      : _user = user,
        super(key: key);

  final User _user;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final FirebaseDatabase database = FirebaseDatabase.instance;
  late User _user;

  @override
  void initState() {
    _user = widget._user;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${message.notification?.title}'),
      ));
    });

    return Scaffold(
      backgroundColor: Color(0xFF555481),
      body: Column(
        children: [
          CustomAppBarTop(user: _user,), // Custom app bar goes here
          Expanded(
            child: ReadRides(database.ref()), // Main content goes here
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
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side of the app bar (profile pic)

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserInfoScreen(user: _user,),
                ),
              );
            },
            icon: _user.photoURL != null
                ? ClipOval(
              child: Image.network(
                _user.photoURL!,
                width: 40.0,
                height: 40.0,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.account_circle,
                    size: 40.0,
                    color: Colors.white,
                  );
                },
              ),
            )
                : Icon(
              Icons.account_circle,
              size: 40.0,
              color: Colors.white,
            ),
          ),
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
            Colors.grey.withOpacity(0.7)
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => MessagePage()));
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
    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${message.notification?.title}'),
      ));
    });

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
              backgroundImage: AssetImage(''), // Aqui a imagem de utilizador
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


class MessagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      appBar: AppBar(title: Text('Chat', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),), centerTitle: true,backgroundColor: Color(0xFF555481), leading: IconButton(icon: Icon(Icons.arrow_back_ios_sharp), color: Colors.white, onPressed: (){Navigator.pop(context);},),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  MessageBubble(
                    message: 'Hello!',
                    isMe: false,
                  ),
                  MessageBubble(
                    message: 'Hi there!',
                    isMe: true,
                  ),
                  MessageBubble(
                    message: 'How are you?',
                    isMe: false,
                  ),
                  MessageBubble(
                    message: 'I\'m fine, thanks!',
                    isMe: true,
                  ),
                ],
              ),
            ),
            MessageInputField(),
          ],
        ),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String message;
  final bool isMe;

  const MessageBubble({required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? Colors.blue : Colors.grey, //diferentes cores para mensagem enviada ou recebida
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class MessageInputField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: Color(0xFF555481),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type your message...',
                hintStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          IconButton(
            icon: Icon(Icons.send),
            color: Colors.white,
            onPressed: () {
              // Handle sending message
            },
          ),
        ],
      ),
    );
  }
}