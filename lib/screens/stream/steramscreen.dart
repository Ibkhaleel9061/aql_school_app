import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/widgets/searchBar.dart';
import 'package:aql_school_app/widgets/streamcardblushpink.dart';
import 'package:aql_school_app/widgets/stremcardiceblue.dart';
import 'package:flutter/material.dart';

class StreamScreen extends StatefulWidget {
  @override
  _StreamsPageState createState() => _StreamsPageState();
}

class _StreamsPageState extends State<StreamScreen> {
  //
  bool showMyStreams = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Streams", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          //Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBarx(onChanged: (value) {}),
          ),
          // Tap button for stream input
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _streamTabButton("All Streams", !showMyStreams, () {
                setState(() {
                  showMyStreams = false;
                });
              }),
              _streamTabButton("My Streams", showMyStreams, () {
                setState(() {
                  showMyStreams = true;
                });
              }),
            ],
          ),

          // Stream List
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 21, left: 18, right: 18),
              child: ListView(
                children: showMyStreams
                    ? _buildMyStreams()
                    : _buildAllStreams(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // tap button  widget
  Widget _streamTabButton(String title, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 170, // Updated width
        height: 40, // Updated height
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        padding: const EdgeInsets.fromLTRB(18, 11, 18, 11), // Updated padding
        decoration: BoxDecoration(
          color: isActive ? AppColors.buttoncolor : Colors.white,
          borderRadius: BorderRadius.circular(10), // Updated border radius
          border: Border.all(
            color: Colors.black12,
            width: 0.5, // Added border width
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.white : AppColors.textcolor,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  // List of all streams widget
  List<Widget> _buildAllStreams() {
    return [
      StreamCardIceBlue(),
      StreamCardBlushPink(),
      StreamCardBlushPink(),
      StreamCardBlushPink(),
      StreamCardBlushPink(),
    ];
  }

  List<Widget> _buildMyStreams() {
    return [
      StreamCardIceBlue(),
      StreamCardIceBlue(),
      StreamCardIceBlue(),
      StreamCardIceBlue(),
    ];
  }
}
