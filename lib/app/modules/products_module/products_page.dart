import 'package:aryanherbals/app/modules/products_module/products_controller.dart';
import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/provider/getCategory_Response.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_text_theme.dart';
import '../../utils/strings.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/commonAppBarWithSelectCategory.dart';

class ProductsPage extends GetView<ProductsController> {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.categoryList.isEmpty || controller.tabController == null
          ? Container(
              color: Colors.white,
              child: const CupertinoActivityIndicator(
                color: greenColor,
                radius: 30,
              ),
            )
          : DefaultTabController(
              length: controller.categoryList.length,
              child: Scaffold(
                appBar: CustomAppBarWithSelectCategory(
                  title: controller.customerName.value,
                  showBackButton: true,
                  actions: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          //color: Colors.red,
                          height: 50,
                          width: 60,
                          child: InkWell(
                            onTap: () async {
                              var id = controller.myService.isSalesManLoggedIn.value == 'salesperson'
                                  ? await UserPref().getCustomerID()
                                  : await UserPref().getUserID();
                              Get.toNamed(Routes.ORDER_HISTORY, arguments: int.parse(id));
                            },
                            child: const Icon(
                              Icons.history,
                              size: 25,
                              color: whiteColor,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: controller.myService.isSalesManLoggedIn.value == 'salesperson' ? 10 : 0),
                          child: Stack(
                            children: [
                              SizedBox(
                                //color: Colors.red,
                                height: 50,
                                width: 60,
                                child: InkWell(
                                  onTap: () => Get.toNamed(Routes.CART),
                                  child: const Icon(
                                    Icons.shopping_cart_outlined,
                                    size: 25,
                                    color: whiteColor,
                                  ),
                                ),
                              ),
                              Obx(
                                () => Positioned(
                                  top: 0,
                                  right: 2,
                                  child: controller.myService.cartLength.value == 0
                                      ? const SizedBox()
                                      : CircleAvatar(
                                          radius: 12,
                                          backgroundColor: whiteColor,
                                          child: Text(
                                            (controller.myService.cartLength.value).toString(),
                                            style: splashTextStyle.copyWith(fontSize: 10, color: greenColor),
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        controller.myService.isSalesManLoggedIn.value == 'salesperson'
                            ? const SizedBox()
                            : InkWell(
                                onTap: () => Get.toNamed(Routes.NOTIFIICATIONS),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                  child: Image.asset(
                                    'assets/images/ri_notification.png',
                                    height: 27,
                                    width: 27,
                                  ),
                                ),
                              ),
                        controller.myService.isSalesManLoggedIn.value == 'salesperson'
                            ? const SizedBox()
                            : InkWell(
                                onTap: () => Get.toNamed(Routes.PROFILE),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: CircleAvatar(
                                      backgroundColor: whiteColor,
                                      radius: 15,
                                      child: Image.asset(
                                        'assets/images/profile_image.png',
                                        width: 17,
                                        height: 17,
                                      )),
                                ),
                              ),
                      ],
                    ),
                  ],
                  bottomTabs: IgnorePointer(
                    ignoring: controller.showLoader.value,
                    child: Column(
                      children: [
                        TabBar(
                            onTap: (value) {
                              controller.subCategoryList.value = controller.categoryList[value].subcategory ?? [];
                              if (controller.subCategoryList.value[0].name != "All") {
                                controller.subCategoryList.value.insert(0, Subcategory(name: "All", categoryId: "", id: "", code: "", image: ""));
                              }
                            },
                            labelPadding: EdgeInsets.zero,
                            controller: controller.tabController,
                            padding: EdgeInsets.zero,
                            labelStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: whiteColor),
                            indicatorPadding: EdgeInsets.zero,
                            dividerColor: whiteColor,
                            indicatorColor: Colors.transparent,
                            unselectedLabelStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: whiteColor.withOpacity(0.3)),
                            tabs: controller.categoryList
                                .map(
                                  (e) => Tab(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                                            decoration: BoxDecoration(
                                                color: greenColor.withOpacity(0.6),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: blackColor.withOpacity(0.2),
                                                      offset: const Offset(0, 2),
                                                      spreadRadius: 2.0,
                                                      blurRadius: 2)
                                                ],
                                                border: Border.all(color: greyColor.withOpacity(0.5)),
                                                borderRadius: BorderRadius.circular(8)),
                                            child: Center(child: Text(e.name.toString())),
                                          ),
                                        ),
                                      ],
                                    ),
                                    //text: e.name.toString(),
                                  ),
                                )
                                .toList()),
                        Obx(
                          () => Container(
                            height: 40,
                            color: Colors.white,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.subCategoryList.value.length,
                              itemBuilder: (context, index) {
                                return Obx(
                                  () => InkWell(
                                    onTap: () async {
                                      if (controller.selectedSubCategory.value != index) {
                                        controller.selectedSubCategory.value = index;
                                        controller.update();
                                        await controller.getProducts(
                                            controller.subCategoryList[index].categoryId, controller.subCategoryList[index].id);
                                      }
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      height: 25,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(color: greyColor.withOpacity(0.4), offset: const Offset(0, 2), spreadRadius: 1.5, blurRadius: 2),
                                          if (controller.selectedSubCategory.value == index)
                                            BoxShadow(color: greyColor.withOpacity(0.8), offset: const Offset(0, 2), spreadRadius: 1.5, blurRadius: 2)
                                        ],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: greyColor.withOpacity(0.4), width: 1.5),
                                        color: controller.selectedSubCategory.value == index ? greenColor : whiteColor.withOpacity(0.9),
                                      ),
                                      child: Center(
                                        child: Text(
                                          controller.subCategoryList[index].name ?? "",
                                          style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: controller.selectedSubCategory.value == index ? whiteColor : greenColor),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                body: Obx(
                  () {
                    if (controller.categoryList.isEmpty || controller.tabController == null) {
                      return const Center(
                        child: CupertinoActivityIndicator(
                          color: greenColor,
                          radius: 30,
                        ),
                      );
                    } else {
                      return TabBarView(
                        controller: controller.tabController,
                        children: controller.categoryList
                            .map((category) => Stack(
                                  children: [
                                    controller.productList.value.isEmpty && controller.showLoader.value == false
                                        ? const Center(
                                            child: Text(
                                            "No product available",
                                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                          ))
                                        : ListView.builder(
                                            itemCount: controller.productList.value.length,
                                            itemBuilder: (context, index) {
                                              return InkWell(
                                                onTap: () =>
                                                    Get.toNamed(Routes.PRODUCT_DETAILS, arguments: controller.productList.value[index].productid),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: textFieldBorderColor, width: 1.5),
                                                  ),
                                                  padding: const EdgeInsets.only(
                                                    bottom: 5,
                                                  ),
                                                  margin: EdgeInsets.only(left: 15, right: 15, bottom: 8, top: index == 0 ? 20 : 8),
                                                  child: Row(
                                                    children: [
                                                      Stack(
                                                        children: [
                                                          Container(
                                                            padding: const EdgeInsets.all(8),
                                                            height: 110,
                                                            width: 110,
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(10),
                                                                color: orangeColor,
                                                              ),
                                                              child: ClipRRect(
                                                                  borderRadius: BorderRadius.circular(10),
                                                                  child: Image.network(
                                                                    baseUrl + controller.productList[index].image!,
                                                                    //fit: BoxFit.fill,
                                                                  )),
                                                            ),
                                                          ),
                                                          Positioned(
                                                            bottom: 0,
                                                            left: 15,
                                                            right: 15,
                                                            child: controller.productList[index].quantity == 0
                                                                ? InkWell(
                                                                    onTap: () async {
                                                                      await controller.addToCart(
                                                                          int.parse(controller.productList[index].productid ?? '0'), 1, true);
                                                                    },
                                                                    child: Container(
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(8),
                                                                          border: Border.all(color: greyContainerBorderColor, width: 0.5),
                                                                          color: whiteColor),
                                                                      margin: const EdgeInsets.symmetric(horizontal: 10),
                                                                      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                                                                      child: Center(
                                                                        child: Text(
                                                                          add,
                                                                          style: customerNameTextStyle.copyWith(fontSize: 12, color: brownColor),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  )
                                                                : Container(
                                                                    decoration: BoxDecoration(
                                                                        borderRadius: BorderRadius.circular(10),
                                                                        border: Border.all(color: greyContainerBorderColor),
                                                                        color: whiteColor),
                                                                    padding: const EdgeInsets.all(2),
                                                                    child: Row(
                                                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                      children: [
                                                                        InkWell(
                                                                          onTap: () async {
                                                                            if (controller.productList.value[index].quantity == 1) {
                                                                              await controller.addToCart(
                                                                                  int.parse(controller.productList.value[index].productid ?? '0'),
                                                                                  0,
                                                                                  true);
                                                                            } else {
                                                                              await controller.addToCart(
                                                                                  int.parse(controller.productList.value[index].productid ?? '0'),
                                                                                  -1,
                                                                                  true);
                                                                            }
                                                                          },
                                                                          child: const Icon(
                                                                            Icons.remove,
                                                                            color: brownColor,
                                                                            size: 16,
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                          controller.productList.value[index].quantity.toString(),
                                                                          style: splashTextStyle.copyWith(color: brownColor),
                                                                        ),
                                                                        InkWell(
                                                                          onTap: () async {
                                                                            await controller.addToCart(
                                                                                int.parse(controller.productList.value[index].productid ?? '0'),
                                                                                1,
                                                                                true);
                                                                          },
                                                                          child: const Icon(
                                                                            Icons.add,
                                                                            color: brownColor,
                                                                            size: 16,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                          )
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        width: 12,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          SizedBox(
                                                            // color: Colors.red,
                                                            width: Get.width * 0.45,
                                                            child: Text(
                                                              controller.productList.value[index].name ?? notAvailable,
                                                              style: customerNameTextStyle,
                                                              maxLines: 3,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                          Text(
                                                            '£${controller.productList.value[index].price ?? notAvailable.toString()}',
                                                            style: splashTextStyle.copyWith(color: greenColor, height: 2),
                                                          ),
                                                          /*                            RichText(
                                    text: TextSpan(
                                        text: availability,
                                        style: productAvailableTextStyle.copyWith(
                                          color: customerNameBlackColor,
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: ' ${controller.productList.value[index].availability ?? notAvailable}',
                                            style: productAvailableTextStyle.copyWith(
                                              color: controller.productList.value[index].availability! == 'Out Of Stock' ? Colors.red : greenColor,
                                            ),
                                          )
                                        ]),
                                  ),*/
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                    controller.showLoader.value
                                        ? Center(
                                            child: Container(
                                              height: double.infinity,
                                              width: double.infinity,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.6)),
                                              child: const Center(
                                                child: CupertinoActivityIndicator(
                                                  color: greenColor,
                                                  radius: 30,
                                                ),
                                              ),
                                            ),
                                          )
                                        : const SizedBox()
                                  ],
                                ))
                            .toList(),
                      );
                    }
                  },
                ),
              ),
            ),
    );
  }
}
