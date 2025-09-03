import 'package:day1/Screens/Api/Api_Handel.dart';
import 'package:day1/Screens/Auth/SignInScreen.dart';
import 'package:day1/Screens/Home_Screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // SharedPreferences prefs = await SharedPreferences.getInstance();
  // bool rememberMe = prefs.getBool('remember_me') ?? false;
  //
  // // Check if user should be signed out
  // if (!rememberMe && FirebaseAuth.instance.currentUser != null) {
  //   await FirebaseAuth.instance.signOut();
  // }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            fontFamily: "Inter"

        ),
        home: Signinscreen()
    );
  }
}
