import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:aql_school_app/widgets/searchBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SubjectScreen extends StatefulWidget {
  @override
  _SubjectPageState createState() => _SubjectPageState();
}

class _SubjectPageState extends State<SubjectScreen> {
  bool showMyStreams = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Subjects", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () {},
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBarx(onChanged: (value) {}),
          ),

          //List view for subjacent
          Expanded(child: ListView(children: _SubjectLists())),
        ],
      ),
    );
  }

  List<Widget> _SubjectLists() {
    return [
      // Subject List items
      _buildStreamCard(
        'Biology', // Fixed spelling
        AppIcons.biology,
        AppColors.iceblue,
      ),
      _buildStreamCard(
        'Chemistry', // Fixed spelling
        AppIcons.chemistry,
        AppColors.iceblue,
      ),
      _buildStreamCard(
        'Physics', // Fixed spelling
        AppIcons.physics,
        AppColors.blushpink,
      ),
      _buildStreamCard(
        'Chemistry', // Fixed spelling
        AppIcons.chemistry,
        AppColors.iceblue,
      ),
      _buildStreamCard('English', AppIcons.english, AppColors.blushpink),
      _buildStreamCard('Maths', AppIcons.math, AppColors.iceblue),
    ];
  }
}

// Subject Listview card  widget
Widget _buildStreamCard(String title, String iconsubject, Color color) {
  return Container(
    width: 350,
    height: 64,
    margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    padding: EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        SvgPicture.asset(
          iconsubject, // Path to your SVG file
          width: 24, // Set the width
          height: 24, // Set the height
        ),
        SizedBox(width: 20.0),
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}
