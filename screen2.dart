import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Screen2 extends StatelessWidget {
  //String name;
   const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    final arg = ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>;
    return  Scaffold(
      appBar: AppBar(
        title: Text('SCREEN 2'),
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back)),
        
      ),
      body: Container(
        child: Text('${arg['name']}'),
      ),
    );
  }
}