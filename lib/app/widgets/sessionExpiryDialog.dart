import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../routes/app_pages.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_theme.dart';
import '../utils/user_preferences.dart';

class SessionExpiredDialog {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,  // Prevents dismissing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Session Expired"),
          content: Text("Your session has expired. Please log in again.", style: splashTextStyle.copyWith(color: customerNameBlackColor)),
          actions: [
            ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(greenColor),
                ),
                onPressed: () async {
                  // Future.delayed(const Duration(milliseconds: 100),() async => await UserPref()
                  //     .deleteUserDetails(),);
                  Get.offAllNamed(Routes.WELCOME);
                },
                child: Text(
                  "Go to Login",
                  style: textFieldSearchTextStyle.copyWith(color: whiteColor),
                )),
          ],
        );
      },
    );
  }
}
