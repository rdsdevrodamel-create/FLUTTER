
import 'package:flutter/material.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  final TextEditingController _cont = TextEditingController();

  @override
  void dispose() {
    _cont.dispose();
    super.dispose();
  }

  void msgBox(BuildContext context, String message, {String title = 'Message'}) {
  showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}


  final List<Map<String, dynamic>> items = [
    {
      'icn': Icons.local_pharmacy,
      'title': "Pharmacy",
      'subtitle': "Drug/Medicine",
    },
    {
      'icn': Icons.shopping_bag,
      'title': "Grocery",
      'subtitle': "Grocery Items",
    },
    {
      'icn': Icons.badge,
      'title': "Promotions",
      'subtitle': "Grocery & Medicine",
    },
    {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
     {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
     {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
     {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
     {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
     {
      'icn': Icons.motorcycle,
      'title': "Track Order",
      'subtitle': "Ordered Item",
    },
    
  ];

  @override
  Widget build(BuildContext context) {
    Color primaryColor = Colors.white;
    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. FIXED TOP SECTION (Location + Search Bar stay pinned)
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(5),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child: Icon(Icons.location_on),
                        ),
                        SizedBox(width: 5),
                        Text("Tuguegarao City, Philippines"),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Container(
                      padding: const EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(10)),
                        color: Colors.grey.withValues(alpha: 0.1),
                      ),
                      child: TextField(
                        controller: _cont,
                        decoration: const InputDecoration(
                          hintText: 'Search for products',
                          icon: Icon(Icons.search),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),                                   
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 10, right: 0),
              child: Container(
                width: double.infinity,
                height: 100,                
                decoration: BoxDecoration(
                  color: Color(0xFFB51B24),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10))
                ),
                child: Row(
                  children: [
                    Padding(padding: EdgeInsets.all(20),
                      child: SizedBox(
                        width: 150,
                        child: Text("Your Health and Needs in one place.",
                            style: TextStyle(
                              color: primaryColor,
                            ),
                          ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox( 
                    child: Column(
                      children: [
                          CircleAvatar(
                            child: IconButton(onPressed: (){}, icon: Icon(Icons.local_pharmacy)),
                          ),
                          Center(
                            child:  Text("Pharmacy", 
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          )                          
                      ],
                    )                                     
                  ),    

                  SizedBox( 
                    child: Column(
                      children: [
                          CircleAvatar(
                            child: IconButton(onPressed: (){}, icon: Icon(Icons.shopping_bag)),
                          ),
                          Center(
                            child:  Text("Grocery", 
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          )
                      ],
                    )                                     
                  ),          
                ],
              ),
            ),  

            SizedBox(height: 10,),

            Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Hot deals"),

                  GestureDetector(
                    onTap: (){
                      msgBox(context, "TESTING");
                    },
                    child: Text("See All" , style: TextStyle(color: Colors.blueAccent),),
                  )
                  
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 20, right:  20),
              child:  Divider(color: Colors.grey, thickness: 2,),
            ),
           
                   
             Expanded(
                child: SingleChildScrollView(
                  child: Container(
                        width: double.infinity,
                        decoration:  BoxDecoration(
                          color: primaryColor,                          
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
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
                ),
                ),
              


          ],
        ),
      ),
    );
  }

    Widget cardCon({required IconData icn, String? title, String? subtitle ,VoidCallback? tap}) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        //height: 150,
        child: Card(
          color: Colors.white,
          elevation: 4,
          margin: EdgeInsets.zero, // Removed margin to let SizedBox manage size
          child: InkWell(
            onTap: tap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icn, size: 36),
                  const SizedBox(height: 8),
                  Text(
                    title ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
