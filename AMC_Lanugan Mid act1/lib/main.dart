import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(FacebookApp());
}

// Root of the application
class FacebookApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Facebook UI",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}