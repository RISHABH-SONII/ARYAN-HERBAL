import 'package:aryanherbals/app/modules/new_order_module/new_order_controller.dart';
import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:aryanherbals/app/widgets/commonButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_text_theme.dart';
import '../../utils/strings.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/commonAppBarWithSearchField.dart';

class NewOrderPage extends GetView<NewOrderController> {
  const NewOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offNamed(Routes.DASHBOARD);
        return false; // Prevent default back button behavior
      },
      child: Scaffold(
        appBar: CustomAppBarWithSearchField(
          title: newOrder,
          showBackButton: true,
          onChanged: (value) async {
            if (value.isNotEmpty) {
              await controller.searchCustomerApi(value);
            }
          },
          onBackPressed: () => Get.offNamed(Routes.DASHBOARD),
        ),
        body: Obx(
          () => controller.showLoader.value
              ? const Center(
                  child: CupertinoActivityIndicator(
                  color: greenColor,
                  radius: 30,
                ))
              : ListView.builder(
                  itemCount: controller.customerList.value.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Future.delayed(const Duration(milliseconds: 10), () async {
                          await UserPref().setCustomerID(controller.customerList[index].id ?? "");
                        });
                        Future.delayed(const Duration(milliseconds: 100),
                            () => Get.toNamed(Routes.PRODUCTS, arguments: controller.customerList[index].company ?? aryanHerbals));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: textFieldBorderColor, width: 1.5),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              child: Image.asset(index % 2 == 0 ? 'assets/images/Ellipse 1.png' : 'assets/images/Ellipse 1 (1).png'),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(controller.customerList.value[index].company ?? notAvailable, style: customerNameTextStyle),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/bxs_map.png',
                                        height: 12,
                                        width: 12,
                                      ),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      Text(
                                        controller.customerList.value[index].city ?? notAvailable,
                                        style: customerNameTextStyle.copyWith(color: customerLocationGreyColor),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        bottomNavigationBar: Obx(
          () => controller.customerList.value.isEmpty
              ? const SizedBox()
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: CommonButton(
                    textColor: whiteColor,
                    buttonColor: greenColor,
                    buttonName: requestCreateNewCustomer,
                    onClick: () {
                      Get.toNamed(Routes.NEW_CUSTOMER);
                    },
                  ),
                ),
        ),
      ),
    );
  }
}
