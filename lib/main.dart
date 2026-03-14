import 'package:crafty_bay/app/crafty_bay_app.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

//Project Structure
//Theming setup
//Firebase setup
//Crashlytics + Analytics setup
//localization
//Routing

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CraftyBayApp());
}
