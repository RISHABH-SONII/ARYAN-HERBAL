import 'package:aryanherbals/app/modules/my_order_module/my_order_controller.dart';
import 'package:aryanherbals/app/routes/app_pages.dart';
import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:aryanherbals/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_text_theme.dart';
import '../../widgets/customAppBar.dart';

class MyOrderPage extends GetView<MyOrderController> {
  const MyOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: CustomAppBar(
          title: myOrders,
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
        body: Column(
          children: [
            SizedBox(
              height: 55,
              child: TabBar(
                onTap: (value) {
                  controller.tabIndex.value = value;
                },
                indicator: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: greenColor,
                      width: 2.5,
                    ),
                  ),
                ),
                dividerColor: whiteColor,
                labelStyle: customerNameTextStyle,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 2.5,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: greenColor,
                labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                indicatorColor: greenColor,
                unselectedLabelColor: greyColor,
                tabs: <Widget>[
                  Tab(
                    child: Text(
                      myOrders,
                    ),
                  ),
                  Tab(
                    child: Text(
                      myInvoice,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Obx(
                    () => ListView.builder(
                      itemCount: controller.orderHistoryData.value.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: textFieldBorderColor, width: 1.5),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 15.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('$orderNo${controller.orderHistoryData.value[index].referenceNo}',
                                        style: customerNameTextStyle.copyWith(fontSize: 15, fontWeight: FontWeight.w600)),
                                    Row(
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                              text: items,
                                              style: productAvailableTextStyle.copyWith(
                                                  color: customerNameBlackColor, fontWeight: FontWeight.w400, fontSize: 10),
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
                                                  color: customerNameBlackColor, fontWeight: FontWeight.w400, fontSize: 10),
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
                                        style: customerNameTextStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: greyColor)),
                                  ],
                                ),
                              ),
                              const Divider(
                                color: textFieldBorderColor,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4),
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
                                      margin: const EdgeInsets.only(left: 6, right: 10),
                                      height: 10,
                                      width: 9,
                                    ),
                                    Text('$order ${controller.orderHistoryData.value[index].status}',
                                        style: splashTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                                    const Spacer(),
                                    InkWell(
                                        onTap: () {
                                          Get.toNamed(Routes.openPdf, arguments: [controller.orderHistoryData[index].invoice]);
                                        },
                                        child: Text(viewPdf,
                                            style: customerNameTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: greyColor))),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Obx(
                    () => ListView.builder(
                      itemCount: controller.orderHistoryData.value.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: textFieldBorderColor, width: 1.5),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 15.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('$orderNo${controller.orderHistoryData.value[index].referenceNo}',
                                        style: customerNameTextStyle.copyWith(fontSize: 15, fontWeight: FontWeight.w600)),
                                    Text(controller.myService.formatDateTime(controller.orderHistoryData.value[index].date ?? ''),
                                        style: customerNameTextStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: greyColor)),
                                  ],
                                ),
                              ),
                              const Divider(
                                color: textFieldBorderColor,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        color: greyContainerColor,
                                        shape: BoxShape.circle,
                                      ),
                                      margin: const EdgeInsets.only(left: 6, right: 10),
                                      height: 10,
                                      width: 9,
                                    ),
                                    Text(invoiceStatus, style: splashTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600)),
                                    const Spacer(),
                                    InkWell(
                                      onTap: () {
                                        controller.myService.downloadPdf(controller.orderHistoryData[index].invoice.toString(), context);
                                        /*controller.downloadPDF(index, controller.orderHistoryData[index].invoice.toString(),
                                            controller.orderHistoryData[index].referenceNo.toString());*/
                                        //Get.toNamed(Routes.openPdf, arguments: [controller.orderHistoryData[index].invoice]);
                                      },
                                      child: Row(
                                        children: [
                                          Obx(() => Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 5),
                                                child: controller.pdfLoaders[index]
                                                    ? const SizedBox(
                                                        height: 18, width: 18, child: CircularProgressIndicator(color: Colors.green, strokeWidth: 3))
                                                    : Image.asset(
                                                        'assets/images/bx_download.png',
                                                        width: 16,
                                                        height: 16,
                                                      ),
                                              )),
                                          Text(viewPdf,
                                              style: customerNameTextStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: greyColor)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
