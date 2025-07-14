import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class XTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String? prefixIconPath;
  final String? suffixIconPath;
  final bool obscureText;
  final VoidCallback? onSuffixIconPressed;
  final TextInputType? keyboardType;
  final double width;
  final double height;
  final double borderWidth;
  final double borderRadius;
  final double gap;
  final double opacity;
  final Color borderColor;
  final Color hintColor;
  final double fontSize;

  const XTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.prefixIconPath,
    this.suffixIconPath,
    this.obscureText = false,
    this.onSuffixIconPressed,
    this.keyboardType,
    this.width = 350,
    this.height = 52,
    this.borderWidth = 0.5,
    this.borderRadius = 10,
    this.gap = 10,
    this.opacity = 1,
    this.borderColor = Colors.black12,
    this.hintColor = Colors.grey,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Opacity(
        opacity: opacity,
        child: TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            prefixIcon: prefixIconPath != null
                ? Padding(
                    padding: EdgeInsets.all(gap),
                    child: SvgPicture.asset(
                      prefixIconPath!,
                      height: 22,
                      width: 22,
                    ),
                  )
                : null,
            suffixIcon: suffixIconPath != null
                ? InkWell(
                    onTap: onSuffixIconPressed,
                    child: Padding(
                      padding: EdgeInsets.all(gap * 1.9), // 19px equivalent
                      child: SvgPicture.asset(
                        suffixIconPath!,
                        height: 17,
                        width: 17,
                      ),
                    ),
                  )
                : null,
            hintText: hintText,
            hintStyle: TextStyle(color: hintColor, fontSize: fontSize),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor, width: borderWidth),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor, width: borderWidth),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor, width: borderWidth),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: gap * 1.5, // 15px equivalent
              vertical: gap * 1.5, // 15px equivalent
            ),
          ),
        ),
      ),
    );
  }
}
