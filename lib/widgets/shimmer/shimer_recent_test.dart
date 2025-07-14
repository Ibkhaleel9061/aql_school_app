
import 'package:aql_school_app/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerRecentTestCard extends StatelessWidget {
  const ShimmerRecentTestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.bordercolor, width: 1.0),
          
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subject & Chapter
            Row(
              children: [
                shimmerBox(width: 80, height: 16),
                const SizedBox(width: 5),
                
                const SizedBox(width: 5),
                shimmerBox(width: 80, height: 16),
              ],
            ),
            const SizedBox(height: 5),
            // Title
            shimmerBox(width: 250, height: 20),
            const SizedBox(height: 15),
            // Score & Timer Row
            Row(
              children: [
                shimmerCircle(size: 32),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerBox(width: 60, height: 18),
                    SizedBox(height: 5),
                    shimmerBox(width: 100, height: 18),
                  ],
                ),
                const SizedBox(width: 20),
                shimmerCircle(size: 32),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerBox(width: 60, height: 18),
                    SizedBox(height: 5),
                    shimmerBox(width: 80, height: 18),
                  ],
                ),
                const Spacer(),
                shimmerCircle(size: 90),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget shimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget shimmerCircle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
    );
  }
}
