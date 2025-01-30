import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:machinetestlqal/constants/colors.dart';
import 'package:machinetestlqal/constants/group_gridviewlist.dart';

import 'package:machinetestlqal/constants/icons.dart';
import 'package:machinetestlqal/constants/image.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  // Background Layer
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(bgmomandchild), // Background image
                      fit: BoxFit.cover,
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 80),
                        child: Container(
                          alignment: Alignment.centerLeft,
                          height: 80,
                          width: double.infinity,
                          child: Row(
                            children: [
                              Container(
                                // Profile Picture --------------------------------
                                width: 70,
                                height: 70,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey,
                                ),
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(profilepic),
                                  backgroundColor: Colors.transparent,
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Welcome Text------------------------------
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Welcome Back',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 18),
                                  ),
                                  Text(
                                    'Mohammed Ameen 🤟',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Notification Icon-----------------
                      Positioned(
                        right: 0,
                        bottom: 85,
                        child: Stack(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Iconsax.notification,
                                color: Colors.white,
                                size: 35.0,
                              ),
                              onPressed: () {},
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Text(
                                  '3+',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Foreground Layer containing the dropdown buttons 'Stream', 'Subject', 'Chapter'
                Container(
                  margin: const EdgeInsets.only(top: 220, left: 20, right: 20),
                  width: double.infinity,
                  height: 330,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.xwhite,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Dropdownbutton(
                        iconpath: streamIcon,
                        hint: 'Stream',
                        items: ['items 1', 'item 2', 'item 3', 'item 4'],
                      ),
                      Dropdownbutton(
                        iconpath: subjectIcon,
                        hint: 'Subject',
                        items: ['item 1', 'item 2', 'item 3'],
                      ),
                      Dropdownbutton(
                        iconpath: chapterIcon,
                        hint: 'Chapter',
                        items: ['item 1', 'item 2', 'item 3', 'item 4'],
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttoncolor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 20, horizontal: 90),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.paste, //Iconsax.receipt_edit,
                                  size: 20,
                                  color: Colors.white),
                              SizedBox(width: 8),
                              Text("Quick test",
                                  style: TextStyle(
                                      fontSize: 19, color: Colors.white)),
                            ],
                          ))
                    ],
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 12),
              color: Colors.yellow,
              width: double.infinity,
              height: 330,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recent Test',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w900),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            print('See More');
                          },
                          child: Text(
                            "See More",
                            style: TextStyle(color: Colors.blue, fontSize: 16),
                          ),
                        )
                      ],
                    ),
                    RecentTest(),
                    SizedBox(height: 10),
                    RecentTest(),
                  ],
                ),
              ),
            ),
            //My stream container
            Container(
              margin: const EdgeInsets.only(top: 12),
              //color: Colors.green,
              width: double.infinity,
              height: 127,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'My Steram',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w900),
                        ),
                        Spacer(),
                      ],
                    ),
                    Container(
                      height: 100,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                        //elevation: 0,*************************
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              SizedBox(width: 10),
                              Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Image.asset(
                                    // Replace with your image path
                                    upseusc, // Provide the correct path to your image asset
                                    fit: BoxFit
                                        .contain, // Choose how the image should fit within the container
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8.0, top: 15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'UPSC CSE',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      '6 Subjects | 84 Chapters',
                                      style: TextStyle(
                                          fontSize: 18, color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.all(25.0),
                                child: Icon(Icons.verified_rounded,
                                    size: 24, color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class RecentTest extends StatelessWidget {
  const RecentTest({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 146,
      color: Colors.blue,
    );
  }
}

// Drop down button widget
class Dropdownbutton extends StatefulWidget {
  final String iconpath;
  final String hint;
  final List<String> items;

  const Dropdownbutton({
    required this.iconpath,
    required this.hint,
    required this.items,
    super.key,
  });

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<Dropdownbutton> {
  // String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black12),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black12),
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  widget.iconpath,
                  width: 24,
                  height: 24,
                ),
              ),
            ),
            hint: Text(widget.hint),
            // value: selectedValue,
            onChanged: (newValue) {
              setState(() {
                // selectedValue = newValue;
                print(newValue);
              });
            },
            items: widget.items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
