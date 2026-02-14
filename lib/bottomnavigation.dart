import 'package:flutter/material.dart';
import 'package:miniproject/LikeScreens.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/homepage.dart';
import 'package:miniproject/language.dart';
import 'package:miniproject/mycart.dart';
import 'package:miniproject/offer_details1.dart';
import 'package:miniproject/profile.dart';
import 'package:miniproject/searchscreen.dart';
import 'package:miniproject/settings.dart';

class BottomnavigationScreen extends StatefulWidget {
  const BottomnavigationScreen({super.key});

  @override
  State<BottomnavigationScreen> createState() => _BottomnavigationScreenState();
}

class _BottomnavigationScreenState extends State<BottomnavigationScreen> {
  List<Widget> screens = [
    HomeScreen(),
    Searchscreen(),
    LikeScreens(),
    MycartScreen(),
    ProfileScreen(),
  ];
  int _currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      

      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            _currentindex = value;
          });
        },
        currentIndex: _currentindex,
        selectedItemColor: Appcolors.primary,
        unselectedItemColor: Color(0xff595A58),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 30),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined, size: 30),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_outlined, size: 30),
            label: 'Fvourite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, size: 30),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_3_outlined, size: 30),
            label: 'Person',
          ),
        ],
      ),
       body: screens[_currentindex],

      
    );
  }
}
