import 'package:aryanherbals/app/modules/login_module/login_controller.dart';
import 'package:aryanherbals/app/utils/strings.dart';
import 'package:aryanherbals/app/widgets/commonButton.dart';
import 'package:aryanherbals/app/widgets/customSwitch.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Image.asset(
            "assets/images/login_imges.png",
            height: Get.height / 2,
            width: Get.width,
            fit: BoxFit.fitWidth,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Get.height / 1.8,
              width: Get.width,
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(welcomeText, style: loginTextStyle),
                  Text(signInToAccount, style: splashTextStyle.copyWith(fontWeight: FontWeight.w400)),
                  Container(
                    margin: const EdgeInsets.only(top: 20, bottom: 10),
                    height: 57,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.0),
                      border: Border.all(color: textFieldBorderColor, width: 1.2),
                    ),
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      controller: controller.userIdController,
                      onChanged: (value) {
                        controller.isEmailValid.value = controller.isValidEmail(value);
                        print('$value');
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: userId,
                        prefixIcon: Image.asset(
                          'assets/images/ic_email.png',
                          width: 10.0,
                          height: 10.0,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 10),
                    height: 57,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.0),
                      border: Border.all(color: textFieldBorderColor, width: 1.2),
                    ),
                    child: Obx(
                      () => TextField(
                        keyboardType: TextInputType.emailAddress,
                        controller: controller.passwordController,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: password,
                            prefixIcon: Image.asset(
                              'assets/images/ic_pass.png',
                              width: 10.0,
                              height: 10.0,
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: InkWell(
                                onTap: () => controller.changeShowPasswordStatus(),
                                child: Image.asset(
                                  'assets/images/visiblityImage.png',
                                  color: controller.showPassword.value ? greyColor : greenColor,
                                ),
                              ),
                            )),
                        obscureText: controller.showPassword.value,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Row(
                      children: [
                        Obx(
                          () => CustomSwitch(
                            value: controller.enableButton.value,
                            onChanged: (value) {
                              controller.enableButton.value = value;
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          rememberMe,
                          style: splashTextStyle.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                        )
                      ],
                    ),
                  ),
                  Obx(
                    () => controller.showLoader.value
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CupertinoActivityIndicator(
                                color: greenColor,
                                radius: 20,
                              ),
                            ),
                          )
                        : CommonButton(
                            buttonColor: greenColor,
                            onClick: () async {
                              await controller.verifyAndLogin();
                            },
                            buttonName: login,
                            textColor: whiteColor,
                          ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
