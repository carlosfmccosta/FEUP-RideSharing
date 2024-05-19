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
import 'dart:convert';
import 'package:http/http.dart' as http;


class ReadRides extends StatefulWidget {
  final DatabaseReference databaseReference;
  ReadRides(this.databaseReference); // Update the constructor

  get allRides => _ReadRides().allRides;

  @override
  _ReadRides createState() => _ReadRides();
}

class _ReadRides extends State<ReadRides> with ChangeNotifier {
  final _displayText = 'All Rides: ';
  List<Map<String, dynamic>> allRides = [];

  @override
  void initState() {
    super.initState();
    _activateListeners(widget.databaseReference);
  }

  void _activateListeners(DatabaseReference databaseRef) {
    databaseRef.child("rides").onValue.listen((event) {
      if (event.snapshot.value == null) {
        print("snapshot event null!!");
      } else {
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
          final rideId = ride['rideId'].toString(); // Ensure rideId is a string

          print(driver);
          final rideMap = {
            'driver': driver,
            'capacity': capacity,
            'occupation': occupation,
            'departure': departure,
            'arrival': arrival,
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
      }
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
        title: Text(_displayText, style: TextStyle(color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              onPressed: () {
                /*aqui vai o que queremos fazer quando pressioando*/
              },
              icon: Icon(Icons.filter_list, size: 32, color: Colors.white),
            ),
          )
        ],
      ),
      body: allRides.isNotEmpty
          ? ListView.builder(
        itemCount: allRides.length,
        itemBuilder: (context, index) {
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
                  ],
                ),
              ),
              child: ListTile(
                title: Text(
                  ride['driver'].toString().toUpperCase(),
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                    'Capacity: ${ride['capacity']}, Current: ${ride['occupation']} \n From: ${ride['start_city']}, \n To: ${ride['end_city']}',
                    style: TextStyle(color: Colors.white)),
                trailing: Text(
                    'Departure: ${ride['departure']} \n Car Plate: ${ride['car_plate']}',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  // Navigate to RideDetailsPage with databaseReference
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RideDetailsPage(
                        ride: ride,
                        userEmail: FirebaseAuth.instance.currentUser?.email,
                        databaseReference: widget.databaseReference,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      )
          : Center(child: Text('No rides available. ')),
    );
  }
}



class RideDetailsPage extends StatelessWidget {
  final String _displayText = 'Ride: ';
  final Map<String, dynamic> ride;
  final String? userEmail;
  final DatabaseReference databaseReference;

  RideDetailsPage({
    Key? key,
    required this.ride,
    required this.userEmail,
    required this.databaseReference,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
        future: getRoute(ride['start_latitude'], ride['start_longitude'], ride['end_latitude'] , ride['end_longitude']),
        builder: (context, AsyncSnapshot<Map<String, dynamic>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting){
            return Scaffold(
              backgroundColor: Color(0xFF555481),
              appBar: AppBar(
                backgroundColor: Color(0xFF555481),
                title: Text(_displayText, style: TextStyle(color: Colors.white)),
              ),
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else{
            final duration = snapshot.data!['routes'][0]['duration'];
            final durationMinutes = (duration/60).toInt();
            final durationHours = (durationMinutes/60).toInt();
            final remainingMinutes = durationMinutes - durationHours*60;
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
                    Text(durationHours > 1 ? 'Duration: $durationHours h $remainingMinutes min' : 'Duration: $durationMinutes min',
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
        });
  }

  Future<Map<String, dynamic>> getRoute(String startLat, String startLon, String endLat, String endLon) async {
    final apiUrl = 'http://router.project-osrm.org/route/v1/driving/$startLon,$startLat;$endLon,$endLat?overview=full&steps=true';
    final response = await http.get(Uri.parse(apiUrl));
    if(response.statusCode == 200){
      return jsonDecode(response.body);
    } else{
      throw Exception('Failed to fetch route');
    }
  }

  //This requires the database to be adding users
  /*
  Future<String> getUserFCMToken(String userEmail) async {
    DatabaseReference userRef = FirebaseDatabase.instance.reference().child('users').child(userEmail);
    DataSnapshot snapshot = await userRef.child('fcmToken').once();
    return snapshot.value.toString();
  }
   */

    final bool isDriver = ride['userEmail'] == userEmail;
    final String rideId = ride['rideId'].toString(); // Ensure rideId is a string

    return Scaffold(
      backgroundColor: Color(0xFF555481),
      appBar: AppBar(
        backgroundColor: Color(0xFF555481),
        title: Text(_displayText, style: TextStyle(color: Colors.white)),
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
            Text('Car Plate: ${ride['car_plate']}', style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Ride Information
            Text(
              'Departure Time: ${ride['departure']}',
              style: TextStyle(fontSize: 16.0, color: Colors.white),
            ),
            SizedBox(height: 8.0),
            Text('Arrival Time: Not implemented yet', style: TextStyle(color: Colors.white),),
            SizedBox(height: 8.0),
            Text('Duration: Not implemented yet', style: TextStyle(color: Colors.white),),
            SizedBox(height: 8.0),
            Text('Capacity: ${ride['capacity']}, Current: ${ride['current_ocupation']}', style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Route Information
            Text(
              'Origin: ${ride['start_city']}',
              style: TextStyle(fontSize: 16.0, color: Colors.white),
            ),
            SizedBox(height: 8.0),
            Text('Destination: ${ride['end_city']}', style: TextStyle(color: Colors.white),),
            SizedBox(height: 16.0),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Open map functionality
                  },
                  child: Text('Open in Maps'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (userEmail != ride['userEmail']) {
                      // Join Ride functionality
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Cannot join your own ride.', style: TextStyle(color: Colors.red)),
                        ),
                      );
                    }
                  },
                  child: Text(ride['current_ocupation'] == ride['capacity'] ? 'Ride Full' : 'Join Ride'),
                ),
                if (isDriver)
                  ElevatedButton(
                    onPressed: () {
                      // Call function to delete the ride
                      deleteRide(context, rideId, databaseReference);
                    },
                    child: Text('End Ride'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Function to delete the ride
  void deleteRide(BuildContext context, String rideId, DatabaseReference databaseReference) {
    DatabaseReference ridesRef = databaseReference.child('rides').child(rideId);

    ridesRef.remove().then((_) {
      // Data removed successfully
      print('Ride deleted successfully');
      Navigator.pop(context); // Close the details page after deleting
    }).catchError((error) {
      // Error occurred while removing data
      print('Error removing ride data: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting ride: $error', style: TextStyle(color: Colors.red)),
        ),
      );
    });
  }
}