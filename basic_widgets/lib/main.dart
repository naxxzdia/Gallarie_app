import 'package:basic_widgets/layout_screen.dart';
import 'package:basic_widgets/navbar_screen.dart';
import 'package:flutter/material.dart';

// import 'home_screen.dart';
// import 'layout_screen.dart';

void main (){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'flutter basic widgets!',
      home: NavbarScreen(),
    );
  }
}