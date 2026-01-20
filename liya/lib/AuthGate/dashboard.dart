import 'package:flutter/material.dart';
import 'package:liya/Home/home_page.dart';
import 'package:liya/cart/cart_page.dart';
import 'package:liya/profile/profile_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int index = 0;

  final pages = const [
    HomePage(),
    CartPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medical Pharmacy"),
        backgroundColor: const Color.fromARGB(225, 129, 140, 145),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              
            },
          )
        ],
      ),
      body: pages[index],
     
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(225, 129, 140, 145),
        currentIndex: index,
        onTap: (value) => setState(() => index = value),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
