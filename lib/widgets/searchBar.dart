import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:machinetestlqal/constants/colors.dart';
import 'package:machinetestlqal/constants/icons.dart';

class SearchBarx extends StatelessWidget {
  //final TextEditingController controller;
  final Function(String) onChanged;

  const SearchBarx({
    super.key,
    //required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: EdgeInsets.only(left: 8, top: 8),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: TextField(
        //controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Search Streams',
          hintStyle: TextStyle(color: AppColors.grey, fontSize: 24),
          border: InputBorder.none,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(11),
            child: SvgPicture.asset(
              searchIcon,
            ),
          ),
        ),
      ),
      // ),
    );
  }
}
