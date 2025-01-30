import 'package:flutter/material.dart';

// this forme is used to highlight the last letter of the text

class HighlightLastLetter extends StatelessWidget {
  final String text;
  final Color lastLetterColor;
  final Color defaultTextColor;
  // final double fontSize;

  const HighlightLastLetter({
    super.key,
    required this.text,
    required this.lastLetterColor,
    required this.defaultTextColor,
    // required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return SizedBox.shrink();

    // Extract the last letter and the rest of the text
    String lastLetter = text.substring(text.length - 1);
    String restOfText = text.substring(0, text.length - 1);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: restOfText,
            style: TextStyle(
              color: defaultTextColor,
              // fontSize: fontSize
            ),
          ),
          TextSpan(
            text: lastLetter,
            style: TextStyle(
              color: lastLetterColor,
              //  fontSize: fontSize
            ),
          ),
        ],
      ),
    );
  }
}
