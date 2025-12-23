import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:automobile/main1.dart';
import 'baketpage.dart';
import 'basket.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drawer Demo',
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text('Drivers', style: GoogleFonts.dancingScript()),
          actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_basket),
                if (basket.isNotEmpty)
                  Positioned(
                    right: 0,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        basket.length.toString(),
                        style: const TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BasketPage()),
              );
             },
          ),
        ],

        ),
        drawer: Drawer(
          backgroundColor: Colors.deepPurpleAccent,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              const DrawerHeader(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image:AssetImage('assets/bugatti.jpg'), 
                    fit: BoxFit.cover,
                  ),
                ),
                child: Text(
                  'List of car`s brand',
                  style: TextStyle(
                    color: Colors.cyanAccent, 
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),

              Builder(
              builder: (context) => ListTile(
                title: const Text(
                  "Lamborghini",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  
                  Navigator.pop(context);

                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductsPage(
                        categoryName: "Lamborghini`s spare parts",
                        products: [
                          ListTile(
                            leading: Image.asset('assets/Lamborghinisexhaust.gif'),
                            title: Text("Exhaust pipe for Lamborghini Aventador 700LP Coupe"),
                            subtitle: Text("5000 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),                          
                          ListTile(
                            leading: Image.asset('assets/aventadorpistons.gif'),
                            title: Text("Pistons of Lamborghini Aventador LP780 Ultimae Roadster"),
                            subtitle: Text("4500 dollars for complete"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: Image.asset('assets/lamborghiniclutch.gif'),
                            title: Text("Exhaust clutch for Lamborghini Aventador 700LP Coupe"),
                            subtitle: Text("6000 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

              Builder(
              builder: (context) => ListTile(
                title: const Text(
                  "Bugatti",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  
                  Navigator.pop(context);

                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductsPage(
                        categoryName: "Bugatti`s spare parts",
                        products: [
                          ListTile(
                            leading: Image.asset('assets/bugatti_kuzov.jpg'),
                            title: Text("Carbody for Bugatti Chiron Super Sport 300+"),
                            subtitle: Text("399.000 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),

                          ListTile(
                            leading: Image.asset('assets/Waterpumpbugatti.jpg'),
                            title: Text("Water pump for bugatti chiron"),
                            subtitle: Text("226 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Builder(
              builder: (context) => ListTile(
                title: const Text(
                  "Mclaren",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  
                  Navigator.pop(context);

                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductsPage(
                        categoryName: "Mclaren`s spare parts",
                        products: [
                          ListTile(
                            leading: Image.asset('assets/mclarenfilter.webp'),
                            title: Text("Air Filter for Mclaren 720s"),
                            subtitle: Text("193 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),                          
                          ListTile(
                            leading: Image.asset('assets/mclarenwheel.webp'),
                            title: Text("All set of wheels for MClaren Senna"),
                            subtitle: Text("12000 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: Image.asset('assets/mclarensteer.webp'),
                            title: Text("Steering wheel for Mclaren 12S"),
                            subtitle: Text("4500 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Builder(
              builder: (context) => ListTile(
                title: const Text(
                  "Ferrari",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  // Закрываем Drawer
                  Navigator.pop(context);

                  // Переходим на ProductsPage
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductsPage(
                        categoryName: "Ferrari`s spare parts",
                        products: [
                          ListTile(
                            leading: Image.asset('assets/Brakeferrari.webp'),
                            title: Text("Ferrari California 458 Italia Rear CCM Carbon Brake Rotor"),
                            subtitle: Text("930 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),                          
                          ListTile(
                            leading: Image.asset('assets/suspferrari.webp'),
                            title: Text("Ferrari 458 challange suspension wishbone arm"),
                            subtitle: Text("630 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: Image.asset('assets/knuckleferrari.webp'),
                            title: Text("Ferrari 812 Front Right Steering Knuckle Silver"),
                            subtitle: Text("544 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Builder(
              builder: (context) => ListTile(
                title: const Text(
                  "Audi",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  // Закрываем Drawer
                  Navigator.pop(context);

                  // Переходим на ProductsPage
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductsPage(
                        categoryName: "Audi`s spare parts",
                        products: [
                          ListTile(
                            leading: Image.asset('assets/audifuelinj.jpg'),
                            title: Text("Audi Fuel Injector Kit"),
                            subtitle: Text("1500 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),                          
                          ListTile(
                            leading: Image.asset('assets/audiair.jpg'),
                            title: Text("Audi VW Engine Oil Filter Kit "),
                            subtitle: Text("25 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: Image.asset('assets/audiclutch.jpg'),
                            title: Text("Audi Clutch Kit"),
                            subtitle: Text("2000 dollars"),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Supply is added to busket"),
                                  duration: Duration(seconds: 2),
                                  backgroundColor: Colors.green, 
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            ],
          ),
        ),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Text(
            '''Parts for those who choose maximum performance, cutting-edge technology, and status. We supply components for sports cars, supercars, and hypercars — from original parts to rare and exclusive solutions for tuning and maintenance.''',
            style:TextStyle(
              fontSize: 20,
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 17),
              Image(
                image: AssetImage('assets/bugatti1.jpg'),
              ),
          Text(
            '''We sell spare parts of cars for such luxurious cars as Bugatti, Ferrari, Mclaren, Audi etc.''',
            style:TextStyle(
            fontSize: 20,
            color: Colors.amber,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 17),
              Image(
                image: AssetImage('assets/spares.jpg'),
              ),
              SizedBox(height: 17),
            Text(
              '''Our ateliers are situated in worth 40 countries. Amongst them America, Britain, UAE, Belgium and other rest of countries.But main headquarters are situated in Britain and America.''',
              style:TextStyle(
              fontSize: 20,
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),          
        ),
      ),
    );
  }
}
