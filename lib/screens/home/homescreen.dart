import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:machinetestlqal/constants/colors.dart';
import 'package:machinetestlqal/constants/icons.dart';
import 'package:machinetestlqal/constants/image.dart';
import 'package:machinetestlqal/providers/exame_result_provider.dart';
import 'package:machinetestlqal/screens/home/widget/allstream.dart';
import 'package:machinetestlqal/screens/home/widget/dropdownbutton.dart';
import 'package:machinetestlqal/widgets/stremcardiceblue.dart';
import 'package:provider/provider.dart';

import 'widget/recent_test.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  // Function to convert seconds to HH:MM:SS format

  String formatDuration(int seconds) {
    Duration duration = Duration(seconds: seconds);
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inHours)}:${twoDigits(duration.inMinutes.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ExamResultProvider>(builder: (context, snapshot, _) {
        if (snapshot.studentModelx == null ||
            snapshot.studentModelx!.response == null) {
          return Center(
            child: CircularProgressIndicator(), // Show a loader if data is null
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    // Background Layer
                    width: double.infinity,
                    height: 200,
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
                          padding: const EdgeInsets.only(top: 30),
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
                                  size: 32.0,
                                ),
                                onPressed: () {},
                              ),
                              Positioned(
                                right: 8,
                                top: 3,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: Center(
                                    child: const Text(
                                      '3+',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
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
                    margin:
                        const EdgeInsets.only(top: 160, left: 20, right: 20),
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
                                Icon(
                                    Iconsax
                                        .receipt_edit, //Iconsax.receipt_edit,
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
              // Recent Test Container
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                child: Row(
                  children: [
                    Text(
                      'Recent Test',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        snapshot.toggleCount();
                        //StudentProvider.toggleCount();
                        print('seeeee');
                      },
                      child: Text(
                        snapshot.count ==
                                snapshot.studentModelx!.response!.length
                            ? "See Less"
                            : "See More",
                        style: TextStyle(color: Colors.blue, fontSize: 16),
                      ),
                    )
                  ],
                ),
              ),
              // Recent Test Cards

              ListView.separated(
                padding: const EdgeInsets.all(13),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount:
                    snapshot.studentModelx!.response!.length > snapshot.count
                        ? snapshot.count
                        : (snapshot.studentModelx!.response!.length),
                itemBuilder: (context, index) => RecentTestCard(
                  title: snapshot.studentModelx?.response![index].topic?.title ??'Aldehydes, ketones and\ncarboxylic acids',
                  score:
                      snapshot.studentModelx?.response![index].totalScore ?? 0,
                  subject: snapshot.studentModelx?.response![index].topic?.subject?.name ?? 'subject',
                  chapterNo: snapshot
                          .studentModelx?.response![index].topic?.chapterNo ??
                      0,
                  totalscror:
                      snapshot.studentModelx?.response?[index].totalScore ?? 0,
                  marke:
                      snapshot.studentModelx?.response?[index].marksObtained ??
                          0,
                  duration: formatDuration(
                      snapshot.studentModelx?.response?[index].duration ?? 0),
                  onRetake: () {},
                ),
              ),
              //

              //My stream container
              Container(
                width: double.infinity,
                height: 137,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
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

                      //My Sreams Container
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: StreamCardiceblue(),
                      ),
                    ],
                  ),
                ),
              ),
              //All Stream Container ************
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 0),
                child: Row(
                  children: [
                    Text(
                      'All Steram',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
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
              ),
              //All Stream Cards Container
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                child: Container(
                  height: 250,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      AllStremramCard(),
                      AllStremramCard(),
                      AllStremramCard(),
                      AllStremramCard()
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
