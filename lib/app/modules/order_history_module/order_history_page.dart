import 'package:aryanherbals/app/modules/order_history_module/order_history_controller.dart';
import 'package:aryanherbals/app/utils/strings.dart';
import 'package:aryanherbals/app/widgets/customAppBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';

class OrderHistoryPage extends GetView<OrderHistoryController> {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: orderHistory,
        showBackButton: true,
        actions: [
          Obx(
            () => controller.myService.isDownloading.value
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.0,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "${(controller.myService.downloadProgress.value * 100).toStringAsFixed(0)} % Downloaded",
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ],
                    ),
                  )
                : const SizedBox(),
          )
        ],
      ),
      body: Obx(
        () => controller.showLoader.value
            ? const Center(
                child: CupertinoActivityIndicator(
                color: greenColor,
                radius: 25,
              ))
            : ListView.builder(
                itemCount: controller.orderHistoryData.value.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      index == 0
                          ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                              child: Text(
                                allOrder,
                                style: splashTextStyle.copyWith(color: customerNameBlackColor),
                              ),
                            )
                          : const SizedBox(),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: textFieldBorderColor, width: 1.5),
                        ),
                        // padding: const EdgeInsets.symmetric(vertical: 12),
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15, top: 15, bottom: 10),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 29,
                                    child: Image.asset(index % 2 == 0 ? 'assets/images/Ellipse 1.png' : 'assets/images/Ellipse 1 (1).png'),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(controller.orderHistoryData.value[index].customer ?? notAvailable, style: customerNameTextStyle),
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                                text: items,
                                                style: productAvailableTextStyle.copyWith(
                                                    color: customerNameBlackColor, fontWeight: FontWeight.w400, fontSize: 10, height: 1.5),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: ' ${controller.orderHistoryData.value[index].totalItems}',
                                                    style: productAvailableTextStyle.copyWith(fontWeight: FontWeight.w600, fontSize: 10),
                                                  )
                                                ]),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          RichText(
                                            text: TextSpan(
                                                text: items,
                                                style: productAvailableTextStyle.copyWith(
                                                    color: customerNameBlackColor, fontWeight: FontWeight.w400, fontSize: 10, height: 1.5),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: ' ${controller.orderHistoryData.value[index].grandTotal}',
                                                    style: productAvailableTextStyle.copyWith(fontWeight: FontWeight.w600, fontSize: 10),
                                                  )
                                                ]),
                                          ),
                                        ],
                                      ),
                                      Text(controller.myService.formatDateTime(controller.orderHistoryData.value[index].date ?? ''),
                                          style: customerNameTextStyle.copyWith(
                                              fontSize: 10, fontWeight: FontWeight.w500, color: greyColor, height: 1.5)),
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const Divider(
                              color: textFieldBorderColor,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10, bottom: 10, right: 10, top: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: controller.orderHistoryData.value[index].status == 'pending'
                                          ? Colors.orangeAccent
                                          : controller.orderHistoryData.value[index].status == 'completed'
                                              ? greenColor
                                              : redColor,
                                      shape: BoxShape.circle,
                                    ),
                                    margin: const EdgeInsets.symmetric(horizontal: 10),
                                    height: 10,
                                    width: 9,
                                  ),
                                  Text('$order ${controller.orderHistoryData.value[index].status}',
                                      style: splashTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () => controller.myService.downloadPdf(controller.orderHistoryData[index].invoice, context),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      child: Icon(
                                        Icons.download,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        // controller.launchPdfUrl(controller.orderHistoryData[index].invoice, controller.token);
                                        Get.toNamed(Routes.openPdf, arguments: [controller.orderHistoryData[index].invoice]);
                                        //controller.downloadPDF(controller.orderHistoryData[index].invoice.toString());
                                      },
                                      child: Text(viewPdf,
                                          style: customerNameTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: greyColor))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
