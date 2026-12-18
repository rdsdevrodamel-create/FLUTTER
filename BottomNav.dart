import 'package:flutter/material.dart';
import 'package:rpos/pages/screen1.dart';
import 'package:rpos/pages/screen2.dart';

class bottomNav extends StatefulWidget {
  const bottomNav({super.key});

  @override
  State<bottomNav> createState() => bottomNavState();
}

// ignore: camel_case_types
class bottomNavState extends State<bottomNav> {
  int selectedindex = 0;

  final List<Widget> screens = [
    const Screen1(),
    const Screen2(),
    const Screen1(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(          
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 72,
        title: Image.asset(
            'asset/logoheader.png',
            height: 50,
            fit: BoxFit.contain,
          ),
          
        actions: [
          IconButton(onPressed: () => 
            Navigator.pushNamed(context, 
              '/screen2', 
              arguments: {
                'name': '123'
                }
              ), 
          icon: Icon(Icons.shopping_cart),
          color: Color(0xFFB51B24),
          ),
        ],
        backgroundColor: Colors.white,
      ),
      body: Stack(            
            children: [
                screens[selectedindex],

                // 2. Floating Navbar layer on top
                Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  height: 65,
                  child: BoxCon(),
                ),
              ],
            )

    );
  }


Widget BoxCon(){
  return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        color: const Color(0xFFB51B24),
        // Adds a subtle shadow so it looks like it is floating
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
           navButton(
            icon: Icons.home_filled, 
            onPressed: () {setState(() {
                    selectedindex = 0;
                  });
                },
            isSelected: selectedindex == 0),
           navButton(
              icon: Icons.task, 
              onPressed: () {setState(() {
                    selectedindex = 1;
                  });
                }, 
              isSelected:  selectedindex == 1),
           navButton(
            icon: Icons.settings, 
            onPressed: () {setState(() {
                    selectedindex = 2;
                  });
                },
            isSelected: selectedindex == 2),
        ],
      ),
    );
}

Widget navButton({
  required IconData icon,
  required VoidCallback onPressed,
  bool isSelected = false, // Optional parameter to highlight the active tab
}) {
  return IconButton(
    onPressed: onPressed,
    icon: Icon(
      icon,
      color: isSelected ? Colors.white : Colors.white54,
    ),
  );
}

}