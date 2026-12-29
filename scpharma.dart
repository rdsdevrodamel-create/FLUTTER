import 'package:flutter/material.dart';
import 'package:myappdemo/AppBarHeader.dart';

class scpharma extends StatelessWidget {
  const scpharma({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarHeader(),
      body: SafeArea(child: SizedBox()),
    );
  }
}