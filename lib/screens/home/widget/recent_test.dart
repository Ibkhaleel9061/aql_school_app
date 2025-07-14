import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class RecentTestCard extends StatelessWidget {
  final int score;
  final int? chapterNo;
  final int? totalscror;
  final int? marke;
  final String duration;
  final String title;
  final String subject;
  final VoidCallback onRetake;

  const RecentTestCard({
    super.key,
    required this.title,
    required this.score,
    required this.onRetake,
    required this.chapterNo,
    required this.subject,
    required this.totalscror,
    required this.marke,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 146,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.bordercolor, width: 0.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Top Section
          Stack(
            children: [
              // Subject and Title
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(subject, style: const TextStyle(fontSize: 16)),
                      const Text(' | ', style: TextStyle(fontSize: 16)),
                      Text(
                        'Chapter $chapterNo',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    width: 250,
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              // Retake Button
              Positioned(
                right: 0,
                child: TextButton(
                  onPressed: onRetake,
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.btn_bg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: BorderSide(color: AppColors.buttoncolor, width: 2),
                  ),
                  child: Text(
                    "Retake Test",
                    style: TextStyle(
                      color: AppColors.buttoncolor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Bottom Section
          Row(
            children: [
              // Marks Scored
              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.checkCircle,
                      height: 28,
                      width: 28,
                    ),
                    const SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$marke/$totalscror",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.txtgrey,
                          ),
                        ),
                        const Text(
                          "Marks Scored",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Time Taken
              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.timer, height: 28, width: 28),
                    const SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          duration,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.txtgrey,
                          ),
                        ),
                        const Text(
                          "Time Taken",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Score Percentage
              CircularPercentIndicator(
                radius: 30.0,
                lineWidth: 6.0,
                percent: score / 100,
                center: Text(
                  "$score%",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                progressColor: score >= 50 ? Colors.green : Colors.red,
                backgroundColor: Colors.grey[300]!,
                circularStrokeCap: CircularStrokeCap.round,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
