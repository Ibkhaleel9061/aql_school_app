import 'package:aql_school_app/constants/group_gridviewlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:aql_school_app/constants/image.dart';

class StreamCardBlushPink extends StatelessWidget {
  const StreamCardBlushPink({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.blushpink,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 0,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Image box
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                upseusc, // Replace with NEET icon if available
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: 12),

            // Title and subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'NEET',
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
            ),

            // Crown icon
            SvgPicture.asset(AppIcons.crown, height: 20, width: 20),
          ],
        ),
      ),
    );
  }
}
