import 'dart:io';
import 'package:aql_school_app/constants/colors.dart';
import 'package:flutter/material.dart';

 
 // networking checking 

class AppUtils {
  static Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }
    return false;
  }

  /// Show a normal snackbar with a message
  static showInSnackBarNormal(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        closeIconColor: AppColors.xwhite,
        backgroundColor: AppColors.green,
        showCloseIcon: true,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(5),
        content: Text(
          message,
          // style: TextStyleClass.primaryFont400(15, ColorClass.white),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: AppColors.xwhite,
          ),
        )));
  }
}
