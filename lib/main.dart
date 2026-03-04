import 'package:flutter/material.dart';
import 'Screens/welcome_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/Screens/home_screen.dart';

//to open home screen instead of the welcome screen
void main() async{

  //in order to make sure that all the widget
  //of the SDK are ok
  WidgetsFlutterBinding.ensureInitialized();

  final pref = await SharedPreferences.getInstance();
  //pref.clear();
  String? username = pref.getString("username");
  runApp( MyApp(username: username,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.username});

  final String? username;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasky',

      home: username == null?  WelcomeScreen(): HomeScreen(),
    );
  }
}


