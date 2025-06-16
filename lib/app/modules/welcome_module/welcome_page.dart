import 'package:aryanherbals/app/modules/welcome_module/welcome_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';
import '../../utils/strings.dart';
import '../../widgets/commonButton.dart';

class WelcomePage extends GetView<WelcomeController> {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/Logo.png',
              width: 148,
              height: 148,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 4),
              child: Text(
                splashMessage,
                textAlign: TextAlign.center,
                style: splashTextStyle.copyWith(letterSpacing: 1, height: 1.5),
              ),
            ),
            CommonButton(
              buttonColor: greenColor,
              onClick: () {
                Get.toNamed(Routes.LOGIN);
              },
              buttonName: salesLoginButtonName,
              textColor: whiteColor,
            ),
            InkWell(
              onTap: () {
                Get.toNamed(Routes.LOGIN);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 15),
                height: 57,
                decoration: BoxDecoration(
                  border: Border.all(color: greenColor),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Text(customerLoginButtonName, style: splashTextStyle.copyWith(fontWeight: FontWeight.w600, color: blackColor, fontSize: 15)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
