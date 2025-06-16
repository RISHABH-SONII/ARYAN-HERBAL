import 'package:aryanherbals/app/modules/profile_module/profile_controller.dart';
import 'package:aryanherbals/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';
import '../../widgets/customAppBar.dart';
import '../../widgets/logoutDialogue.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: myProfile,
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
        child: Column(
          children: [
            Stack(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(75),
                child: Image.asset(
                  'assets/images/profilePhoto.png',
                  height: 114,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 10,
                child: CircleAvatar(
                    radius: 12,
                    backgroundColor: greenColor,
                    child: Image.asset(
                      'assets/images/camera.png',
                      height: 12,
                    )),
              )
            ]),
            const SizedBox(
              height: 5,
            ),
            Text(
              controller.myService.userName.value,
              style: splashTextStyle.copyWith(color: customerNameBlackColor, height: 1.5),
            ),
            Text(
              controller.myService.userEmail.value,
              style: textFieldSearchTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: greyColor, height: 1.5),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: textFieldBorderColor, width: 1.5),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              margin: const EdgeInsets.only(top: 20, bottom: 8),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/Group.png',
                          height: 20,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(aboutMe, style: productAvailableTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                        const Spacer(),
                        Image.asset(
                          'assets/images/arrowRight.png',
                          height: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => Get.toNamed(Routes.MY_ORDER),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: textFieldBorderColor, width: 1.5),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/Group 202.png',
                            height: 20,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(myOrders, style: productAvailableTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                          const Spacer(),
                          Image.asset(
                            'assets/images/arrowRight.png',
                            height: 18,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () => logoutDialog(),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: textFieldBorderColor, width: 1.5),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/Group 206.png',
                            height: 20,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(signOut, style: productAvailableTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
