import 'package:flutter/material.dart';
import 'package:market/screens/cart_screen.dart';
import 'package:market/screens/category_screen.dart';
import 'package:market/screens/favorite_screen.dart';
import 'package:market/screens/home_screen.dart';
import 'package:market/screens/profile_screen.dart';


class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget>screens=[
    homescreen (),
    favoritescreen(),
    profilescreen(),
    CartScreen(),
  ];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index=value;
          });
        },
        unselectedItemColor: Colors.grey,
        selectedItemColor:  Color(0xFF534F51),
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(
                Icons.home_filled,
              ),
              label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outlined),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person),
            label: 'profile',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),
            label: 'cart',
          ),
        ],
      ),
      body: screens[index],

    );
  }
}
