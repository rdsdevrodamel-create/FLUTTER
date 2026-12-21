import 'package:flutter/material.dart';

class AppBarHeader extends StatefulWidget implements PreferredSizeWidget {
  const AppBarHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  State<AppBarHeader> createState() => AppBarHeaderState();
}

class AppBarHeaderState extends State<AppBarHeader> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 72,
      backgroundColor: Colors.white,
      title: Image.asset(
        'asset/rds.png',
        height: 50,
        fit: BoxFit.contain,
      ),
      actions: [
        IconButton(
          onPressed: () => Navigator.pushNamed(
            context,
            '/screen2',
            arguments: {'name': '123'},
          ),
          icon: const Icon(
            Icons.shopping_cart,
            color: Color(0xFFB51B24),
          ),
        ),
      ],
    );
  }
}
