import 'package:aryanherbals/app/modules/product_details_module/product_details_controller.dart';
import 'package:aryanherbals/app/widgets/commonButton.dart';
import 'package:aryanherbals/app/widgets/customAppBar.dart';
import 'package:aryanherbals/app/widgets/dot_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';
import '../../utils/strings.dart';

class ProductDetailsPage extends GetView<ProductDetailsController> {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: CustomAppBar(
          title: controller.productsDetails?.value.data?.product?.name ?? notAvailable,
          showBackButton: true,
        ),
        body: controller.showLoader.value
            ? const Center(
                child: CupertinoActivityIndicator(
                  color: greenColor,
                  radius: 20,
                ),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: Get.height / 2.5,
                        child: PageView.builder(
                          controller: controller.pageController,
                          itemCount: controller.productsDetails?.value.data?.images?.length,
                          itemBuilder: (context, index) => ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              baseUrl + (controller.productsDetails?.value.data!.images?[index].photo).toString(),
                              width: Get.width,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Obx(() => DotsIndicator(
                          dotsCount: controller.productsDetails?.value.data?.images?.length ?? 0, position: controller.currentPage.value.toDouble())),
                      Padding(
                        padding: const EdgeInsets.only(top: 15.0),
                        child: Text(
                          controller.productsDetails?.value.data?.product?.name ?? notAvailable,
                          style: customerNameTextStyle.copyWith(fontWeight: FontWeight.w600, height: 2),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '£${controller.productsDetails?.value.data?.product?.price.toString() ?? notAvailable}',
                        style: splashTextStyle.copyWith(color: greenColor, height: 2, fontWeight: FontWeight.w600),
                      ),
                      RichText(
                        text: TextSpan(
                            text: availability,
                            style: productAvailableTextStyle.copyWith(
                              color: customerNameBlackColor,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: ' ${controller.productsDetails?.value.data?.product?.availability ?? notAvailable}',
                                style: productAvailableTextStyle.copyWith(
                                  color: greenColor,
                                ),
                              )
                            ]),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Row(children: [
                            Flexible(
                              flex: 5,
                              child: TextField(
                                controller: controller.priceController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: greenColor, width: 2)),
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.price_change_outlined),
                                  label: Text("price"),
                                  contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                ),
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Flexible(
                              flex: 5,
                              child: TextField(
                                controller: controller.discountController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: greenColor, width: 2)),
                                    contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                    prefixIcon: Icon(Icons.discount_outlined),
                                    border: OutlineInputBorder(),
                                    label: Text("Discount")),
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                              ),
                            )
                          ]),
                          const SizedBox(
                            height: 10,
                          ),
                          TextField(
                            controller: controller.quantityController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: greenColor, width: 2)),
                              contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              border: OutlineInputBorder(),
                              label: Text("Quantity"),
                              prefixIcon: Icon(Icons.production_quantity_limits),
                            ),
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      const Divider(
                        color: dividerColor,
                      ),
                      Text(
                        controller.productsDetails?.value.data?.product?.details ?? notAvailable,
                        style: productAvailableTextStyle.copyWith(fontSize: 13, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: Obx(
          () => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: controller.showLoader.value
                ? const SizedBox()
                : CommonButton(
                    textColor: whiteColor,
                    buttonColor: greenColor,
                    buttonName: controller.alreadyInCart.value ? "Update Cart" : addToCart,
                    onClick: () {
                      controller.proceed(controller.alreadyInCart.value);
                      // if (controller.alreadyInCart.value) {
                      //   Get.toNamed(Routes.CART);
                      // } else {
                      //   controller.proceed();
                      // }
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
