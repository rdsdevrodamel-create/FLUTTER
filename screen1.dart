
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
    'imgUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIxfDYkg0z3gaDuEDs6axCONXw2wctqmSPJ5Z1qLuz-Qg7R48cFdI4M74&s=10', // O gamitin ang direct URL ng Biogesic
    'title': "Biogesic",
    'subtitle': "Paracetamol 500mg",
  },
  {
    'imgUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPrRImp5gujscdhIesPm9Pyr370aUaJVCa7x5C5NYWUFjGAr84p62k0D8&s=10', // Alaxan FR placeholder o direct URL
    'title': "Alaxan FR",
    'subtitle': "Ibuprofen + Paracetamol",
  },
  {
    'imgUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0myNVTKNyjJc25NJLMTytfIqSy3sebfpoA1vVsgXuzm27JVJmuMAnQkg&s=10', // Diatabs placeholder o direct URL
    'title': "Diatabs",
    'subtitle': "Loperamide Hydrochloride",
  },
  {
    'imgUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTu-ARG-ruq_Gf0KhOJY0ybOLm2eTI6cwXFL240SSXQA7cmvvU8QOOBLBcf&s=10', // Diatabs placeholder o direct URL
    'title': "Bioflu",
    'subtitle': "Phenylephrine Hydrochloride + Chlorphenamine Maleate + Paracetamol",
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
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                width: double.infinity,
                height: 150,
                padding: const EdgeInsets.all(16), // Moved padding here and adjusted to 16 so content fits comfortably
                decoration: const BoxDecoration(
                  color: Color(0xFFB51B24),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomLeft: Radius.circular(10),
                  ),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, // Aligns text and button to the left
                      mainAxisAlignment: MainAxisAlignment.spaceAround, // Spaces text and button cleanly
                      children: [
                        SizedBox(
                          width: 150,
                          child: Text(
                            "Your Health and Needs in one place.",
                            style: TextStyle(
                              color: primaryColor, // Ensure primaryColor is defined (e.g., Colors.white)
                              fontSize: 16,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white, // Contrasts nicely with the red banner
                            foregroundColor: const Color(0xFFB51B24), // Matches banner color
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            minimumSize: Size.zero, // Removes excess default button height
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {},
                          child: const Text('Shop Now'),
                        ),
                      ],
                    ),
                    // You can add an Image or Icon here on the right side of the Row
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
                            child: IconButton(
                              onPressed: (){
                                   Navigator.pushNamed(context, '/scPharma');
                              }, 
                              icon: Icon(Icons.local_pharmacy)),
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
                            child: IconButton(
                              onPressed: (){
                               
                              }, 
                              icon: Icon(Icons.shopping_bag)),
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

             Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Hot deals"),
                            GestureDetector(
                              onTap: ()
                              {
                                msgBox(context, "TESTING");
                              },
                              child: Text("See All" , style: TextStyle(color: Colors.blueAccent),),
                            ),
                          ],
                        ),
                      ),
                   
                      Container(
                            width: double.infinity,
                            decoration:  BoxDecoration(
                              color: primaryColor,                          
                            ),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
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
                                  imgUrl: item['imgUrl'],
                                  title: item['title'],
                                  subtitle: item['subtitle'],
                                  tap: () {                                                             
                                    msgBox(context, item['title']);
                                  },
                                );
                              },
                            ),
                          ),
                    ],
                  ),
                ),
              ),
              
          ],
        ),
      ),
    );
  }

    Widget cardCon({ String? imgUrl, String? title, String? subtitle ,VoidCallback? tap}) {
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

                  Expanded(
                  child: Image.network(
                    imgUrl ?? '',
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.medical_services_outlined,
                        size: 36,
                        color: Colors.grey,
                      );
                    },
                  ),
                ),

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
                    style: const TextStyle(fontSize: 12, color: Colors.grey, overflow: TextOverflow.ellipsis),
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
