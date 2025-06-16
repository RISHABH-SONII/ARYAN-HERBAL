import 'package:aryanherbals/app/modules/notifiications_module/notifiications_controller.dart';
import 'package:aryanherbals/app/utils/strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';
import '../../widgets/customAppBar.dart';

class NotificationsPage extends GetView<NotificationsController> {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: notification,
        showBackButton: true,
      ),
      body: Obx(
        () => controller.showLoader.value
            ? const Center(
                child: CupertinoActivityIndicator(
                color: greenColor,
                radius: 25,
              ))
            : ListView.builder(
                itemCount: controller.notificationsData.value.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () => controller.convertDateToHHMM(controller.notificationsData[index].fromDate ?? ""),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14.0),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 29,
                                  child: Image.asset('assets/images/Logo.png'),
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 40,
                                        child: Html(
                                          data: controller.notificationsData[index].comment ?? notAvailable,
                                          style: {
                                            "body": Style(
                                                maxLines: 3, // Limit the number of lines
                                                textOverflow: TextOverflow.ellipsis, // Add ellipsis if the text overflows
                                                color: customerNameBlackColor, // Apply the color from your text style
                                                fontSize: FontSize(14),
                                                fontWeight: FontWeight.w400 // Set font size (optional)
                                                ),
                                          },
                                        ),
                                      ),
                                      // Text(
                                      //   controller.notificationsData.value[index].comment ?? notAvailable,
                                      //   maxLines: 3,
                                      //   style: textFieldSearchTextStyle.copyWith(color: customerNameBlackColor),
                                      // ),
                                      Text(controller.convertDateToHHMM(controller.notificationsData[index].fromDate ?? '') ?? '',
                                          style: customerNameTextStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: greyColor)),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
