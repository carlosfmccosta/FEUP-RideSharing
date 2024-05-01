import 'dart:js';

import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:feup_ridesharing/firebase_options.dart';
import 'package:feup_ridesharing/singn_in_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:feup_ridesharing/main.dart';
import 'package:feup_ridesharing/authentication.dart';
import 'package:feup_ridesharing/database.dart';
import 'package:gherkin/gherkin.dart';

Future<void> GivenIAmLoggedIn() async {
  final googleSignIn = GoogleSignIn();
  final GoogleSignInAccount? account = await googleSignIn.signIn();

  if (account == null){
    throw Exception("Google Sign-In failed");
  }

  final GoogleSignInAuthentication googleAuth = await account.authentication;
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth.accessToken,
    idToken: googleAuth.idToken,
  );

  try {
    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
    if (userCredential.user == null) {
      throw Exception("Firebase Authentication failed");
    }
  } on FirebaseAuthException catch (e) {
    throw Exception("Authentication failed: ${e.message}");
  }
}

Future<void> WhenIOpenTheRidesPage(BuildContext context) async {
  await Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => MyHomePage()),
  );
}

Future<void> ThenIAmAbleToSeeAllRidesCurrentlyBeingOffered() async {
  final rideListFinder = find.byType(ListView);

  final hasRideDataFinder = find.descendant(
    of: rideListFinder,
    matching: (find.byType(ListTile)) 
  );

  expect(hasRideDataFinder, findsWidgets);
}


