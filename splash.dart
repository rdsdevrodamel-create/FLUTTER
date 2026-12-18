import 'package:flutter/material.dart';
import 'dart:async';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () {
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/bottomNv');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: 
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Centers vertically
                    children: [
                      Image.asset(
                        'asset/splashlogo.png', // Double-check if your folder is 'assets/' (plural)
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 16), // Slightly larger gap looks cleaner
                      const CircularProgressIndicator(),
                    ],
                  ),
                ),
              ),

          )
        
    );
  }
}
 