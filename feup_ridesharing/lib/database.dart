import 'package:feup_ridesharing/firebase_options.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_tile_caching/flutter_map_tile_caching.dart';
import 'package:url_launcher/url_launcher.dart';


class ReadRides extends StatefulWidget {
  final FirebaseDatabase database;
  ReadRides(this.database);

  get allRides => _ReadRides().allRides;

  @override
  _ReadRides createState() => _ReadRides();
}

class _ReadRides extends State<ReadRides> with ChangeNotifier{
  final _displayText = 'All Rides: ';
  //final _database = FirebaseDatabase.instance.ref();
  List<Map<String, dynamic>> allRides = [];

  @override
  void initState() {
    super.initState();
    _activateListeners(widget.database.ref());
  }

  void _activateListeners(DatabaseReference databaseRef) {
    databaseRef.child("rides").onValue.listen((event) {
      if(event.snapshot.value == null){
        print("snapshot event null!!");
      }
      if(event.snapshot.value != null) {
        print("snapshot event not null");
        final rides = event.snapshot.value as Map<dynamic, dynamic>;
        allRides.clear();
        for (final ride in rides.values) {
          final driver = ride['driver'] as String;
          final capacity = ride['capacity'] as int;
          final occupation = ride['current_ocupation'] as int;
          final departure = ride['departure'] as String;
          final arrival = ride['arrival'] as String;
          final start_city = ride['start_city'] as String;
          final end_city = ride['end_city'] as String;
          final car_plate = ride['car_plate'] as String;
          final fromFeup = ride['fromFeup'] as bool;
          final userEmail = ride['userEmail'] as String;
          final start_latitude = ride['start_latitude'].toString() as String;
          final start_longitude = ride['start_longitude'].toString() as String;
          final end_latitude = ride['end_latitude'].toString() as String;
          final end_longitude = ride['end_longitude'].toString() as String;
          print(driver);
          final rideMap = {
            'driver':driver,
            'capacity':capacity,
            'occupation':occupation,
            'departure':departure,
            'arrival':arrival,
            'start_city': start_city,
            'end_city': end_city,
            'car_plate': car_plate,
            'fromFeup': fromFeup,
            'userEmail' : userEmail,
            'start_latitude':start_latitude,
            'end_latitude':end_latitude,
            'start_longitude':start_longitude,
            'end_longitude':end_longitude
          };
          allRides.add(rideMap);
        }
      } else {}
      setState(() {
        build(context);
      });
      notifyListeners();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      appBar: AppBar(
        backgroundColor: Color(0xFF555481),
        title: Text(_displayText, style: TextStyle(color: Colors.white),),
        actions: [Padding(
          padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(onPressed: (){/*aqui vai o que queremos fazer quando pressioando*/}, icon: Icon(Icons.filter_list, size: 32, color: Colors.white,)))],
      ),
      body: allRides.isNotEmpty
        ? ListView.builder(
        itemCount: allRides.length,
        itemBuilder: (context,index) {
          final ride = allRides[index];
          return Card(
            elevation: 0,
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF35345D),
                    Color(0xFF35345D),
                  ]
                )
              ),
              child: ListTile(
                title: Text(ride['driver'].toString().toUpperCase(), style: TextStyle(color: Colors.white),),
                subtitle: Text(
                    'Capacity: ${ride['capacity']}, Current: ${ride['occupation']} \n From: ${ride['start_city']}, \n To: ${ride['end_city']}', style: TextStyle(color: Colors.white)),
                trailing: Text('Departure: ${ride['departure']} \n Car Plate: ${ride['car_plate']}', style: TextStyle(color: Colors.white)),
                onTap: () {
                  //Add here code to open a ride
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RideDetailsPage(ride: ride, userEmail: FirebaseAuth.instance.currentUser?.email,)),
                  );
              },
              ),
            ),
          );
        },
      )
          : Center(child:Text('No rides available. '))
    );
  }
}



class RideDetailsPage extends StatelessWidget {
  final _displayText = 'Ride: ';
  final Map<String, dynamic> ride;
  String? userEmail;

  RideDetailsPage({Key? key, required this.ride,required this.userEmail}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF555481),
      appBar: AppBar(
        backgroundColor: Color(0xFF555481),
        title: Text(_displayText, style: TextStyle(color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Driver Information
            Text(
              'Driver: ${ride['driver'].toString().toUpperCase()}',
              style: TextStyle(fontSize: 18.0, color: Colors.white),
            ),
            SizedBox(height: 8.0),
            Text('Car Plate: ${ride['car_plate']}',
              style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Ride Information
            Text(
              'Departure Time: ${ride['departure']}',
              style: TextStyle(fontSize: 16.0, color: Colors.white),
            ),
            SizedBox(height: 8.0),
            Text('Arrival Time: Not implemented yet',
            style: TextStyle(color: Colors.white),),  // Get arrival time from maps in the future
            SizedBox(height: 8.0),
            Text('Duration: Not implemented yet',
            style: TextStyle(color: Colors.white),),  //Get duration from maps
            SizedBox(height: 8.0),
            Text('Capacity: ${ride['capacity']}, Current: ${ride['occupation']}',
            style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Route Information
            Text(
              'Origin: ${ride['start_city']}',
              style: TextStyle(fontSize: 16.0, color: Colors.white),
            ),
            SizedBox(height: 8.0),
            Text('Destination: ${ride['end_city']}',
            style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    String mapUrl = 'https://www.openstreetmap.org/directions?engine=osrm_car&route=${ride['start_latitude']},${ride['start_longitude']};${ride['end_latitude']},${ride['end_longitude']}';
                    Uri uri = Uri.parse(mapUrl);
                    launchUrl(uri);
                  },
                  child: Text('Open in Maps'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if(userEmail != ride['userEmail']){
                      if(ride['occupation'] == ride['capacity']){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('This ride is already full.', style: TextStyle(color: Colors.red),)
                          )
                        );
                      }
                      else{
                        //Send notification to driver + update database
                      }
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Can not join your own ride.', style: TextStyle(color: Colors.red),),
                        )
                      );
                    }
                  },
                  child: Text(
                    ride['occupation'] == ride['capacity'] ? 'Ride Full' : 'Join Ride',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }



  //This requires the database to be adding users
  /*
  Future<String> getUserFCMToken(String userEmail) async {
    DatabaseReference userRef = FirebaseDatabase.instance.reference().child('users').child(userEmail);
    DataSnapshot snapshot = await userRef.child('fcmToken').once();
    return snapshot.value.toString();
  }
   */
}