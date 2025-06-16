import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/dashboard_module/dashboard_controller.dart';
import '../theme/app_text_theme.dart';

void logoutDialog() {
  showDialog(
    context: Get.context!,
    builder: (context) {
      return AlertDialog(
        title: Text("Are you sure you want to logout ?", style: splashTextStyle.copyWith(color: customerNameBlackColor)),
        actions: [
          ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(greenColor),
              ),
              onPressed: () async {
                Get.back();
                logOut();
              },
              child: Text(
                "YES",
                style: textFieldSearchTextStyle.copyWith(color: whiteColor),
              )),
          ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(greenColor),
              ),
              onPressed: () {
                Get.back();
              },
              child: Text(
                "NO",
                style: textFieldSearchTextStyle.copyWith(color: whiteColor),
              )),
        ],
      );
    },
  );
}

Future<void> logOut() async {
  await Get.find<DashboardController>().logoutUser();
}
