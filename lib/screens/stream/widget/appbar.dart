import 'package:flutter/material.dart';

import '../../../constants/colors.dart';

// stream bar stream page

class StreamAppBar extends StatelessWidget {
  final String title;
  final String subtitle;
  const StreamAppBar({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 5),
      color: AppColors.xwhite,
      margin: const EdgeInsets.only(top: 35),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 40, fontWeight: FontWeight.w900, color: Colors.black),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 25, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
