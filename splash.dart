import 'package:material_ui/material_ui.dart';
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

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/bottomNv');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
 // 2. SCROLLABLE BOTTOM SECTION (Banner + Grid scroll together)
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.4),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          width: 150,
                          margin: const EdgeInsets.all(10),
                          child: const Text(
                            "Shop Healthy and Live.",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10), 
                            topRight: Radius.circular(10),
                          ),
                        ),
                        padding: EdgeInsets.all(10),
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min, // Keeps the column tightly sized around its content
                              children: [
                                CircleAvatar(
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.local_pharmacy),
                                  ),
                                ),
                                const SizedBox(height: 8), // Adds spacing between the button and text
                                const Text(
                                  'Pharmacy',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),

                            Column(
                              mainAxisSize: MainAxisSize.min, // Keeps the column tightly sized around its content
                              children: [
                                CircleAvatar(
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.shopping_bag),
                                  ),
                                ),
                                const SizedBox(height: 8), // Adds spacing between the button and text
                                const Text(
                                  'Grocery',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),

                      SizedBox(
                        child: Padding(padding: EdgeInsets.only(left: 30, right: 30),
                          child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Hot Deals'),
                            Text('See All'),
                          ],
                          ),
                        ),
                      ),


                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,                          
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(30, 16, 25, 100),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.0,
                          ),
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return cardCon(
                              icn: item['icn'],
                              title: item['title'],
                              subtitle: item['subtitle'],
                              tap: () {          
                                switch (item['title']){
                                  case 'Pharmacy':
                                     msgBox(context, item['title']);
                                  case 'Grocery':
                                     msgBox(context, item['title']);
                                }                      
                                 
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),