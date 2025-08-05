import 'package:e_commerce_app/components/bottom_nav_bar.dart';
import 'package:e_commerce_app/pages/cart_page.dart';
import 'package:e_commerce_app/pages/shop_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  // This sselected index is to control the bottom nav bar
int _selectedIndex = 0;

// This method will update our selected index
// When the user taps on the bottom bar

void navigateBottomBar(int index){
  setState(() {
    _selectedIndex = index;
  });
}

// Pages to display
final List<Widget> _pages = [
  // Shop Page
  const ShopPage(),

  // Cart Page
  const CartPage()
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Padding(
              padding: EdgeInsets.only(left: 12.0),
              child: Icon(Icons.menu),
            ),
            onPressed: () {Scaffold.of(context).openDrawer();},
            ),
          
        ),
      ),

      drawer: Drawer(
        backgroundColor: Colors.grey[900],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                // Logo
            DrawerHeader(child: Image.asset("lib/images/nike_one_background_removed.png", color: Colors.white, )),

            // Other pages
            const Padding(
              padding: EdgeInsets.only(left: 25.0),
              child: ListTile(
                leading: Icon(Icons.home),
           
     title: Text("Home"),
                iconColor: Colors.white,
                textColor: Colors.white,
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(left: 25.0),
              child: ListTile(
                leading: Icon(Icons.info),
                title: Text("About"),
                iconColor: Colors.white,
                textColor: Colors.white,
              ),
            ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 25.0),
              child: ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                iconColor: Colors.white,
                textColor: Colors.white,
              ),
            )
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}