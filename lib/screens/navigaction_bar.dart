import 'package:aql_school_app/screens/home/homescreen.dart';
import 'package:aql_school_app/screens/profile/profileScreen.dart';
import 'package:aql_school_app/screens/stream/steramscreen.dart';
import 'package:aql_school_app/screens/subject/subject.dart';
import 'package:flutter/material.dart';

class NavigationBarx extends StatefulWidget {
  const NavigationBarx({super.key});

  @override
  State<NavigationBarx> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBarx> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const Homescreen(),
    SubjectScreen(),
    StreamScreen(),
    const UserProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 80,

        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedLabelStyle: const TextStyle(fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          selectedIconTheme: const IconThemeData(size: 33.0),
          unselectedIconTheme: const IconThemeData(size: 30.0),
          iconSize: 24, // Base icon size
          elevation: 0, // Remove default shadow
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.home),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.book),
              ),
              label: 'Subjects',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.description),
              ),
              label: 'Streams',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.person),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
