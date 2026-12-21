import 'package:flutter/material.dart';
import 'package:myappdemo/pages/scpharma.dart';
import 'package:myappdemo/pages/screen1.dart';
import 'package:myappdemo/pages/screen2.dart';
import 'package:myappdemo/BottomNav.dart';
import 'package:myappdemo/splash.dart';
//import 'package:myappdemo/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
     // initialRoute: '/',
      home: Splash(),
      routes: {
       //   '/': (context) => Splash(),
          '/bottomNv': (context) =>  bottomNav(),
          '/screen1': (context) =>   Screen1(),
          '/screen2': (context) =>   Screen2(),
          '/scPharma': (context) =>   scpharma(),
      },
    );
  }
}


