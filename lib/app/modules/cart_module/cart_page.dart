import 'package:aryanherbals/app/modules/cart_module/cart_controller.dart';
import 'package:aryanherbals/app/theme/app_text_theme.dart';
import 'package:aryanherbals/app/widgets/commonButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../utils/strings.dart';
import '../../widgets/customAppBar.dart';

class CartPage extends GetView<CartController> {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: cart,
        showBackButton: true,
        actions: [
          Obx(
            () => IgnorePointer(
              ignoring: controller.myService.cartLength.value == 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text(
                            'Enter your note',
                            style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500, fontSize: 17),
                          ),
                          content: SizedBox(
                            width: double.maxFinite,
                            child: TextField(
                              controller: controller.noteController,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                              maxLength: 30,
                              maxLines: 3,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the dialog
                              },
                              child: Text(
                                'Cancel',
                                style: splashTextStyle.copyWith(color: greenColor, height: 2),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                print(controller.noteController.text); // Handle the input
                                Navigator.pop(context); // Close the dialog
                              },
                              child: Text(
                                'Submit',
                                style: splashTextStyle.copyWith(color: greenColor, height: 2),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text(
                    addNote,
                    style: splashTextStyle.copyWith(
                        color: controller.myService.cartLength.value == 0 ? whiteColor.withOpacity(0.4) : whiteColor, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(
        () => controller.myService.cartData.value.isEmpty
            ? Center(
                child: Text(
                cartIsEmpty,
                style: splashTextStyle,
              ))
            : Stack(
                children: [
                  ListView.builder(
                    itemCount: controller.myService.cartData.value.length,
                    itemBuilder: (context, index) {
                      return Obx(
                        () => Column(
                          children: [
                            Dismissible(
                              key: UniqueKey(),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) async {
                                if (index >= 0 && index < controller.myService.cartData.value.length) {
                                  // await controller.productsController
                                  //     .addToCart(int.parse(controller.myService.cartData.value[index].id ?? '0'), -1, true);
                                  await controller.deleteFromCart(int.parse(controller.myService.cartData.value[index].id ?? ""), index);
                                  // controller.myService.cartData.value.removeAt(index);
                                  /// TODO
                                  //  await controller.productsController.getProducts(controller.myService.cartData.value[index].);
                                }
                              },
                              background: Container(
                                margin: const EdgeInsets.all(10),
                                color: brownColor,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Image.asset(
                                      'assets/images/deleteProduct.png',
                                      height: 25,
                                    ),
                                    const SizedBox(
                                      width: 25,
                                    )
                                  ],
                                ),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: textFieldBorderColor, width: 1.5),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.only(left: 15, right: 15, bottom: 8, top: index == 0 ? 20 : 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Obx(
                                          () => Image.network(
                                            baseUrl + controller.myService.cartData!.value[index].image!,
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      onTap: () => Get.toNamed(Routes.PRODUCT_DETAILS, arguments: controller.myService.cartData[index].id),
                                    ),
                                    //),
                                    const SizedBox(
                                      width: 12,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: Get.width * 0.42,
                                          child: Text(
                                            controller.myService.cartData[index].name ?? '',
                                            style: customerNameTextStyle,
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      'Gross Price : ',
                                                      style: splashTextStyle.copyWith(
                                                        color: greenColor, fontWeight: FontWeight.w400, fontSize: 13,
                                                        //decoration: TextDecoration.lineThrough
                                                      ),
                                                    ),
                                                    Visibility(
                                                      visible: controller.myService.cartData[index].discount != "0.00",
                                                      child: Text(
                                                        "${controller.myService.cartData[index].unitPrice ?? "0.00"} ",
                                                        style: splashTextStyle.copyWith(
                                                            color: Colors.grey,
                                                            fontWeight: FontWeight.w400,
                                                            fontSize: 13,
                                                            decoration: TextDecoration.lineThrough),
                                                      ),
                                                    ),
                                                    Text(
                                                      "${controller.myService.cartData[index].price ?? '0.00'}",
                                                      style: splashTextStyle.copyWith(color: greenColor, fontWeight: FontWeight.w400, fontSize: 13),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  'VAT : ${controller.myService.cartData.value[index].noQuantityTaxVal ?? '0'}',
                                                  style: splashTextStyle.copyWith(color: greyColor, fontWeight: FontWeight.w400, fontSize: 14),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                // controller.priceController.clear();
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    controller.priceController.text =
                                                        controller.myService.cartData[index].unitPrice.toString() == "0.00"
                                                            ? controller.myService.cartData[index].originalPrice.toString()
                                                            : controller.myService.cartData[index].unitPrice.toString();
                                                    controller.discountController.text = controller.myService.cartData[index].discount.toString();
                                                    controller.quantityController.text = controller.myService.cartData[index].quantity.toString();
                                                    return AlertDialog(
                                                      title: Text(
                                                        'You can edit Price, Discount and Quantity from here',
                                                        style: splashTextStyle.copyWith(
                                                            color: customerNameBlackColor, fontWeight: FontWeight.w500, fontSize: 15),
                                                      ),
                                                      content: Column(
                                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          TextField(
                                                            controller: controller.priceController,
                                                            keyboardType: TextInputType.number,
                                                            decoration: const InputDecoration(
                                                              focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: greenColor, width: 2)),
                                                              border: OutlineInputBorder(),
                                                              prefixIcon: Icon(Icons.price_change_outlined),
                                                              label: Text("Edit price"),
                                                              contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                            ),
                                                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                                          ),
                                                          const SizedBox(
                                                            height: 10,
                                                          ),
                                                          TextField(
                                                            controller: controller.discountController,
                                                            keyboardType: TextInputType.number,
                                                            decoration: const InputDecoration(
                                                                focusedBorder:
                                                                    OutlineInputBorder(borderSide: BorderSide(color: greenColor, width: 2)),
                                                                contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                prefixIcon: Icon(Icons.discount_outlined),
                                                                border: OutlineInputBorder(),
                                                                label: Text("Edit Discount price")),
                                                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                                          ),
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
                                                              label: Text("Edit Quantity"),
                                                              prefixIcon: Icon(Icons.production_quantity_limits),
                                                            ),
                                                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                                          ),
                                                        ],
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () {
                                                            Navigator.pop(context); // Close the dialog
                                                          },
                                                          child: Text(
                                                            'Cancel',
                                                            style: splashTextStyle.copyWith(color: greenColor, height: 2),
                                                          ),
                                                        ),
                                                        TextButton(
                                                          onPressed: () {
                                                            print(controller.noteController.text);
                                                            controller.editPrice(true, index);
                                                            // Handle the input
                                                            Navigator.pop(context); // Close the dialog
                                                          },
                                                          child: Text(
                                                            'Submit',
                                                            style: splashTextStyle.copyWith(color: greenColor, height: 2),
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                              child: Column(
                                                children: [
                                                  Container(
                                                    decoration:
                                                        BoxDecoration(border: Border.all(color: greyColor), borderRadius: BorderRadius.circular(5)),
                                                    child: const Icon(
                                                      size: 16,
                                                      Icons.edit,
                                                      color: greyColor,
                                                    ),
                                                  ),
                                                  Text(
                                                    'edit',
                                                    style: splashTextStyle.copyWith(color: greyColor, fontWeight: FontWeight.w400, fontSize: 10),
                                                  )
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(width: 180, child: Divider()),
                                        Text(
                                          'Gross Amount : £${controller.myService.cartData.value[index].totalVat ?? '0'}',
                                          style: splashTextStyle.copyWith(color: greenColor, height: 2),
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    Column(
                                      children: [
                                        InkWell(
                                          child: const Icon(
                                            Icons.add,
                                            color: greenColor,
                                          ),
                                          onTap: () async {
                                            controller.showLoader.value = true;
                                            await controller.productsController
                                                .addToCart(int.parse(controller.myService.cartData.value[index].id ?? '0'), 1, true);
                                            await controller.myService.getCartList();
                                            controller.showLoader.value = false;
                                          },
                                        ),
                                        Obx(
                                          () => Text(
                                            (controller.myService.cartData.value[index].quantity ?? 0).toString(),
                                            style: splashTextStyle.copyWith(height: 2),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            controller.showLoader.value = true;
                                            await controller.productsController.removeFromCart(
                                                int.parse(controller.myService.cartData.value[index].id ?? '0'),
                                                controller.myService.cartData.value[index].categoryId);
                                            // if (controller.productsController.productList.value[index].quantity == 1 ||
                                            //     controller.productsController.productList.value[index].quantity == 0) {
                                            //   await controller.productsController
                                            //       .addToCart(int.parse(controller.myService.cartData.value[index].id ?? '0'), 0, true);
                                            //   controller.showLoader.value = false;
                                            // } else {
                                            //   await controller.productsController
                                            //       .addToCart(int.parse(controller.myService.cartData.value[index].id ?? '0'), -1, true);
                                            //   controller.showLoader.value = false;
                                            // }
                                            await controller.myService.getCartList();
                                            controller.showLoader.value = false;
                                          },
                                          child: const Icon(
                                            Icons.remove,
                                            color: greenColor,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  controller.showLoader.value
                      ? const Center(
                          child: CupertinoActivityIndicator(
                          color: greenColor,
                          radius: 25,
                        ))
                      : const SizedBox()
                ],
              ),
      ),
      bottomNavigationBar: Obx(
        () => controller.myService.cartData.value.length == 0
            ? const SizedBox()
            : SizedBox(
                height: Get.height / 3.6,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //const Divider(),
                          Text(
                            priceDetails,
                            style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                          ),
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$price (${controller.myService.cartData.length} $items)',
                                  style: splashTextStyle.copyWith(color: greyColor, fontWeight: FontWeight.w400, fontSize: 12),
                                ),
                                Text(
                                  '£${(controller.myService.totalPrice.value).toStringAsFixed(2)}',
                                  style: splashTextStyle.copyWith(color: greyColor, fontWeight: FontWeight.w400, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const Divider(),
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Sub Total",
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  '£${(controller.myService.netUnitTotalPrice.value).toStringAsFixed(2)}',
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),

                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total VAT",
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  '£${(controller.myService.totalVatPrice.value).toStringAsFixed(2)}',
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Gross Amount",
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  '£${(controller.myService.totalPrice.value).toStringAsFixed(2)}',
                                  style: splashTextStyle.copyWith(color: customerNameBlackColor, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          const Divider(),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: CommonButton(
                        buttonColor: greenColor,
                        onClick: () {
                          controller.submitOrder();
                        },
                        buttonName: submitOrder,
                        textColor: whiteColor,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
