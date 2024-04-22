import 'package:feup_ridesharing/firebase_options.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';


class ReadRides extends StatefulWidget {
  @override
  _ReadRides createState() => _ReadRides();
}

class _ReadRides extends State<ReadRides> with ChangeNotifier{
  final _displayText = 'All Rides: ';
  final _database = FirebaseDatabase.instance.ref();
  List<Map<String, dynamic>> allRides = [];

  @override
  void initState() {
    super.initState();
    _activateListeners();
  }

  void _activateListeners() {
    _database.child("rides").onValue.listen((event) {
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
            'fromFeup': fromFeup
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
                    Colors.black,
                    Colors.grey.withOpacity(0.7),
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
                  //Page should show more info about the ride, have a button to open the map and have a button to accept the ride that will notify the driver and update the current occupation on the database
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