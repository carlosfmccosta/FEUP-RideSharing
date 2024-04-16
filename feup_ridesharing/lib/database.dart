import 'package:feup_ridesharing/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';


class ReadRides extends StatefulWidget {
  @override
  _ReadRides createState() => _ReadRides();
}

class _ReadRides extends State<ReadRides> with ChangeNotifier{
  final _displayText = 'Rides available: ';
  final _database = FirebaseDatabase.instance.ref();
  List<Map<String, dynamic>> allRides = [];

  @override
  void initState() {
    super.initState();
    _activateListeners();
  }

  void _activateListeners() {
    _database.child("rides").onValue.listen((event) {
      if(event.snapshot.value != null) {
        print("snapshot event not null");
        final rides = event.snapshot.value as List<dynamic>;
        allRides.clear();
        for (final ride in rides) {
          final driver = ride['driver'] as String;
          final capacity = ride['capacity'] as int;
          final occupation = ride['current_ocupation'] as int;
          final departure = ride['departure'] as String;
          final arrival = ride['arrival'] as String;
          final start_city = ride['start_city'] as String;
          final end_city = ride['end_city'] as String;
          final car_plate = ride['car_plate'] as String;
          print(driver);
          final rideMap = {
            'driver':driver,
            'capacity':capacity,
            'occupation':occupation,
            'departure':departure,
            'arrival':arrival,
            'start_city': start_city,
            'end_city': end_city,
            'car_plate': car_plate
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
      appBar: AppBar(
        title: Text(_displayText),
      ),
      body: allRides.isNotEmpty
        ? ListView.builder(
        itemCount: allRides.length,
        itemBuilder: (context,index) {
          final ride = allRides[index];
          return ListTile(
            title: Text(ride['driver']),
            subtitle: Text(
                'Capacity: ${ride['capacity']}, Current: ${ride['occupation']}'),
            trailing: Text('${ride['departure']}'),
            onTap: () {
              //Add here code to open a ride
          },
          );
        },
      )
          : Center(child:Text('No rides available. '))
    );
  }
}