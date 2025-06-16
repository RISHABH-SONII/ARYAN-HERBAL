import 'dart:convert';

import 'package:aryanherbals/app/data/provider/getProductDetails_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../networking/api_client.dart';
import '../../routes/app_pages.dart';
import '../../utils/myService.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';
import '../products_module/products_controller.dart';

class ProductDetailsController extends GetxController {
  //Product? product;
  final myService = Get.find<MyService>();
  final productsController = Get.find<ProductsController>();
  TextEditingController noteController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  var pID;
  var currentPage = 0.obs;
  Rx<GetProductsDetailsResponse>? productsDetails = GetProductsDetailsResponse().obs;
  var showLoader = false.obs;
  var alreadyInCart = false.obs;
  final PageController pageController = PageController();

  @override
  Future<void> onInit() async {
    super.onInit();
    //product = Get.arguments;
    pID = Get.arguments;
    print('PID : $pID');
    await getProductDetails(pID.toString());
    pageController.addListener(() {
      currentPage.value = pageController.page!.round();
    });
  }

  Future<void> getProductDetails(String pID) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    await apiClient.getProductDetails(pID, int.parse(id), await UserPref().getToken()).then((value) {
      print('Value : $value');
      if (value.status == true) {
        alreadyInCart.value = false;
        productsDetails?.value = value;
        print('getProductDetails Successful : ${jsonEncode(productsDetails!.value)}');

        if (productsDetails?.value.data?.product?.quantity.toString() != "0") {
          alreadyInCart.value = true;
        }
        priceController.text = productsDetails?.value.data?.product?.price.toString() ?? "";
        quantityController.text =
            productsDetails?.value.data?.product?.quantity.toString() == "0" ? "1" : productsDetails?.value.data?.product?.quantity.toString() ?? "1";

        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE +++: ${value.message}');
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      if (error is DioException) {
        if (error.response?.statusCode == 401) {
          // Show session expired dialog on 401 error
          SessionExpiredDialog.show(Get.context!); // Assuming you're using GetX for context
        } else {
          showSnackbar('OOPS', error.toString() ?? '');
        }
      } else {
        showSnackbar('OOPS', error.toString() ?? '');
      }
      print("INSIDE ERROR ***: ${error.toString()}");
    });
  }

  Future<void> proceed(bool alreadyInCart) async {
    if (priceController.text.isEmpty) {
      showSnackbar('OOPS', "Please enter price" ?? '');
      return;
    }
    showLoader.value = true;
    if (!alreadyInCart) {
      await productsController.addToCart(int.parse(pID ?? '0'), 1, true);
      showLoader.value = false;
    }
    await editPrice(pID);
    Get.offNamed(Routes.CART);
  }

  Future<void> editPrice(var productId) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    String result = "0";

    print('result : ${result}');
    await apiClient
        .editPrice(
            await UserPref().getToken(),
            int.parse(id),
            int.parse(productId),
            int.parse(quantityController.text.isEmpty ? "1" : quantityController.text),
            result,
            priceController.text,
            discountController.text.isEmpty ? "0" : discountController.text)
        .then((value) async {
      if (value.status == true) {
        await myService.getCartList();
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE editPrice : ${value.message}');
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      if (error is DioException) {
        if (error.response?.statusCode == 401) {
          // Show session expired dialog on 401 error
          SessionExpiredDialog.show(Get.context!); // Assuming you're using GetX for context
        } else {
          showSnackbar('OOPS', error.toString() ?? '');
        }
      } else {
        showSnackbar('OOPS', error.toString() ?? '');
      }
      print("INSIDE ERROR editPrice : ${error.toString()}");
    });
  }
}
