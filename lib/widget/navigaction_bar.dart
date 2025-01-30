import 'package:flutter/material.dart';

import 'package:machinetestlqal/screens/homescreen.dart';
import 'package:iconsax/iconsax.dart';

// Navigation Bar widget
class NavigationBarx extends StatefulWidget {
  const NavigationBarx({super.key});

  @override
  State<NavigationBarx> createState() => _NavigationBarState();
}

//page List
class _NavigationBarState extends State<NavigationBarx> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Homescreen(),
    Center(child: Text('Subjects Page')),
    Center(child: Text('Streams Page')),
    Center(child: Text('Profile Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex], //call the page
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedFontSize: 20,
        unselectedFontSize: 18,
        selectedIconTheme: const IconThemeData(size: 33.0),
        unselectedIconTheme: const IconThemeData(size: 30.0),

        // selectedLabelStyle: TextStyle(
        //   fontSize: 20,
        //   fontWeight: FontWeight.bold,
        //   color: Colors.blue,
        // ),
        // unselectedLabelStyle: TextStyle(
        //   fontSize: 18,
        //   fontWeight: FontWeight.normal,
        //   color: Colors.grey,
        // ),
        // selectedIconTheme: IconThemeData(
        //   size: 33.0,
        // ),
        // unselectedIconTheme: IconThemeData(
        //   size: 30.0,
        // ),

        //navigation bar icons
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.teacher),
            label: 'Subjects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.document_text),
            label: 'Streams',
          ),
          BottomNavigationBarItem(
              icon: Icon(Iconsax.user), label: 'My Profile'),
        ],
      ),
    );
  }
}
