import 'package:aryanherbals/app/utils/strings.dart';
import 'package:aryanherbals/app/widgets/logoutDialogue.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../widgets/customAppBar.dart';
import 'dashboard_controller.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: dashboard,
        showBackButton: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: GridView.builder(
          itemCount: controller.filteredItems.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.1, crossAxisSpacing: 15, mainAxisSpacing: 15),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              if (controller.filteredItems[index].name == newOrder) {
                controller.myService.isSalesManLoggedIn.value == 'salesperson'
                    ? Get.toNamed(Routes.NEW_ORDER)
                    : Get.toNamed(Routes.PRODUCTS, arguments: aryanHerbals);
              } else if (controller.filteredItems[index].name == orderHistory) {
                Get.toNamed(Routes.ORDER_HISTORY, arguments: null);
              } else if (controller.filteredItems[index].name == notification) {
                Get.toNamed(Routes.NOTIFIICATIONS);
              } else if (controller.filteredItems[index].name == profile) {
                Get.toNamed(Routes.PROFILE);
              } else if (controller.filteredItems[index].name == logout) {
                logoutDialog();
              } else {
                Get.toNamed(Routes.NEW_ORDER);
              }
            },
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(
                    color: textFieldBorderColor,
                    width: 1.6,
                  ),
                  borderRadius: BorderRadius.circular(7)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 46,
                    backgroundColor: controller.filteredItems[index].circleColor,
                    child: Image.asset(
                      controller.filteredItems[index].imagePath,
                      height: 34,
                      width: 34,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    controller.filteredItems[index].name,
                    style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500, color: customerNameBlackColor),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.symmetric(vertical: 12),
      //   child: Text(
      //     deleteAccount,
      //     style: splashTextStyle.copyWith(color: Colors.red),
      //     textAlign: TextAlign.center,
      //   ),
      // ),
    );
  }
}
