import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchBarx extends StatelessWidget {
  final Function(String) onChanged;
  final TextEditingController? controller;

  const SearchBarx({super.key, required this.onChanged, this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: AppColors.grey200 ?? Colors.grey, width: 0.5),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Search Streams',
          hintStyle: TextStyle(
            color: AppColors.grey,
            fontSize: 16, // Adjusted to fit better in 48px height
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 16,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(
              AppIcons.searchIcon,
              width: 24,
              height: 24,
              color: AppColors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
