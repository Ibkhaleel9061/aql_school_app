import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:machinetestlqal/constants/colors.dart';
import 'package:machinetestlqal/constants/icons.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class RecentTestCard extends StatelessWidget {
  final String title;
  final int score;
  final VoidCallback onRetake;
  final String chapter;

  const RecentTestCard({
    Key? key,
    required this.title,
    required this.score,
    required this.onRetake,
    required this.chapter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.bordercolor, width: 1.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Container(
                child: Stack(
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(chapter,
                              style: TextStyle(
                                fontSize: 16,
                              )),
                          SizedBox(height: 5),
                          Text(title,
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    // Reteke Text button
                    Container(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: onRetake, // Calls the function when pressed
                        style: TextButton.styleFrom(
                          backgroundColor:
                              AppColors.btn_bg, // Light green background
                          padding:
                              EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          side: BorderSide(
                            color: AppColors.buttoncolor, // Border color
                            width: 2, // Border width
                          ),
                        ),
                        child: Text(
                          "Retake Test",
                          style: TextStyle(
                              color: AppColors.buttoncolor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15,
              ),

              Container(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      checkCircle, // icon crown
                      height: 32,
                      width: 32,
                    ),

                    SizedBox(width: 5),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "18/32",
                          style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: AppColors.txtgrey),
                        ),
                        Text(
                          "Marks Scored",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    SizedBox(width: 15),
                    SvgPicture.asset(
                      timer, // icon crown
                      height: 32,
                      width: 32,
                    ),
                    SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "12:30",
                          style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: AppColors.txtgrey),
                        ),
                        Text(
                          "Time Taken",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    Spacer(),
                    //CircularPercentIndicato
                    CircularPercentIndicator(
                      radius: 30.0,
                      lineWidth: 6.0,
                      percent: score / 100,
                      center: Text("$score%",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      progressColor: score >= 50 ? Colors.green : Colors.red,
                      backgroundColor: Colors.grey[300]!,
                      circularStrokeCap: CircularStrokeCap.round,
                    ),
                  ],
                ),
              ),
              // Retake Test Button

              Column(
                children: [],
              )
            ],
          ),
        ));
  }
}
