import 'package:flutter/material.dart';

import '../constants/colors.dart';

class SinButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SinButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 315,
          height: 66,
          decoration: BoxDecoration(
            color: const Color(0xFF14BF9E),
            borderRadius: BorderRadius.circular(17),
          ),
          child: TextButton(
            onPressed: onPressed,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18.0,
                color: AppColors.xwhite,
              ),
            ),
          ),
        )
      ],
    );
  }
}

////////////////////////////////////////////////////////////////////////////////////////

class SkipButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SkipButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 67,
      height: 34,
      margin: const EdgeInsets.only(top: 64, left: 303),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.grey, // Adjust border color as needed
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          // primary: Colors.blue, // Adjust button color as needed
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: EdgeInsets.zero, // Remove default padding
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white, // Adjust text color as needed
          ),
        ),
      ),
    );
  }
}
