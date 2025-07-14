import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/group_gridviewlist.dart';
import 'package:flutter/material.dart';

class StreamCardIceBlue extends StatelessWidget {
  const StreamCardIceBlue({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.iceblue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Logo
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                upseusc, // Make sure this is the correct asset path
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: 12),

            // Title and Subtitle
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'UPSC CSE',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '6 Subjects | 84 Chapters',
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),

            const Spacer(),

            // Verified Icon
            Icon(Icons.verified_rounded, color: Colors.green, size: 20),
          ],
        ),
      ),
    );
  }
}
