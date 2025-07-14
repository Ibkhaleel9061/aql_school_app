import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:aql_school_app/constants/image.dart';
import 'package:aql_school_app/providers/exame_result_provider.dart';
import 'package:aql_school_app/screens/home/widget/allstream.dart';
import 'package:aql_school_app/screens/home/widget/dropdownbutton.dart';
import 'package:aql_school_app/screens/home/widget/recent_test.dart';
import 'package:aql_school_app/widgets/shimmer/shimer_recent_test.dart';
import 'package:aql_school_app/widgets/stremcardiceblue.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:provider/provider.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  // Function to convert seconds to HH:MM format
  String formatDuration(int seconds) {
    Duration duration = Duration(seconds: seconds);
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inHours)}:${twoDigits(duration.inMinutes.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<ExamResultProvider>(
              builder: (context, snapshot, _) {
                return Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImages.bgMomAndChild),
                          fit: BoxFit.cover,
                        ),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 30),
                        child: Row(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey,
                              ),
                              child: CircleAvatar(
                                radius: 30,
                                backgroundImage: AssetImage(
                                  AppImages.profilePic,
                                ), // Provide the correct path to your image asset
                                backgroundColor: Colors.transparent,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome Back',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  '${snapshot.studentModelx?.response?[0].student?.userDisplayName ?? 'Name....'} ',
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
                    Container(
                      margin: const EdgeInsets.only(
                        top: 160,
                        left: 20,
                        right: 20,
                      ),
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
                            iconpath: AppIcons.streamIcon,
                            hint: 'Stream',
                            items: ['Item 1', 'Item 2', 'Item 3', 'Item 4'],
                          ),
                          Dropdownbutton(
                            iconpath: AppIcons.subjectIcon, //subjectIcon,
                            hint: 'Subject',
                            items: ['Item 1', 'Item 2', 'Item 3'],
                          ),
                          Dropdownbutton(
                            iconpath: AppIcons.chapterIcon, //chapterIcon,
                            hint: 'Chapter',
                            items: ['Item 1', 'Item 2', 'Item 3', 'Item 4'],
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
                                vertical: 20,
                                horizontal: 90,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Iconsax.receipt_edit,
                                  size: 20,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Quick test",
                                  style: TextStyle(
                                    fontSize: 19,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
            Consumer<ExamResultProvider>(
              builder: (context, snapshot, _) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Recent Test',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              snapshot.toggleCount();
                            },
                            child: Text(
                              snapshot.count ==
                                      snapshot.studentModelx?.response?.length
                                  ? "See Less"
                                  : "See More",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Handle case where studentModelx is null
                    if (snapshot.studentModelx?.response == null)
                      ListView.separated(
                        padding: const EdgeInsets.all(13),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10),
                        itemCount: 2, // Show shimmer placeholders
                        itemBuilder: (context, index) =>
                            ShimmerRecentTestCard(),
                      ) //this widegth is for shimmer
                    else
                      ListView.separated(
                        padding: const EdgeInsets.all(13),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10),
                        itemCount:
                            snapshot.count, // Use dynamic count from Provider
                        itemBuilder: (context, index) => RecentTestCard(
                          //
                          title:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .topic
                                  ?.title ??
                              'Aldehydes, ketones and\ncarboxylic acids',
                          score:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .totalScore ??
                              0,
                          subject:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .topic
                                  ?.subject
                                  ?.name ??
                              'subject',
                          chapterNo:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .topic
                                  ?.chapterNo ??
                              0,
                          totalscror:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .totalScore ??
                              0,
                          marke:
                              snapshot
                                  .studentModelx
                                  ?.response?[index]
                                  .marksObtained ??
                              0,
                          duration: formatDuration(
                            snapshot.studentModelx?.response?[index].duration ??
                                0,
                          ),
                          onRetake: () {},
                        ),
                      ),
                  ],
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Stream',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: StreamCardIceBlue(),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'All Streams',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Text(
                          "See More",
                          style: TextStyle(color: Colors.blue, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 280,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        AllStreamCard(),
                        AllStreamCard(),
                        AllStreamCard(),
                        AllStreamCard(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
