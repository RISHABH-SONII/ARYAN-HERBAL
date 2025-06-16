import 'package:aryanherbals/app/utils/myService.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/provider/getCart_Response.dart';
import '../../networking/api_client.dart';
import '../../routes/app_pages.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';
import '../products_module/products_controller.dart';

class CartController extends GetxController {
  final myService = Get.find<MyService>();
  final productsController = Get.find<ProductsController>();
  RxList<CartData> cartData = <CartData>[].obs;
  TextEditingController noteController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  var showLoader = false.obs;
  var sendNote = false.obs;

  @override
  void onInit() {
    super.onInit();
    myService.getCartList();
  }

/*
  Future<void> getCartList() async {
    showLoader.value = true;
    //var cookie = "PHPSESSID=q51ajfi90crecg9vpijtgmqf8p";
    print('TOKEN : ${await UserPref().getToken()}');
    var apiClient = ApiClient();
    await apiClient.getCart(await UserPref().getToken(), int.parse(await UserPref().getCustomerID())).then((value) {
      print('Value : $value');
      if (value.status == true) {
        print('getProductDetails Successful : ${value.message}');
        cartData.value = value.data ?? [];
        print('Cart Length : ${cartData.value.length}');
        myService.cartLength.value = value.totalItems ?? 0;
        myService.totalPrice.value = (value.totalPrice ?? 0).toDouble();
        // myService.totalPrice.value = cartData.value.fold(0, (previousValue, element) => previousValue + double.parse(element.price ?? '0'));
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE : ${value.message}');
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      showSnackbar('OOPS', error.toString() ?? '');
      print("INSIDE ERROR : ${error.toString()}");
    });
  }
*/

  ///delete from cart
  Future<void> deleteFromCart(int productId, int index) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.deleteProductFromCart(await UserPref().getToken(), productId).then((value) async {
      if (value.status == true) {
        print('deleteFromCart : ${value.message}');
        await myService.getCartList();
        await productsController.getProducts(productsController.categoryList[productsController.tabController.index].id,
            productsController.subCategoryList[productsController.selectedSubCategory.value].id ?? "");

        ///
        //await productsController.getProducts();
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE deleteFromCart : ${value.message}');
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
      print("INSIDE ERROR deleteFromCart : ${error.toString()}");
    });
  }

  Future<void> editPrice(bool callProductApi, int index) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    int productId = int.parse(myService.cartData[index].id ?? '0');
    String quantity = myService.cartData[index].quantity.toString();
    String? vat = myService.cartData[index].vat ?? "0.00";
    String result = vat.substring(0, vat.indexOf('.'));
    String? disc = myService.cartData[index].discount ?? "0.00";
    print('VAT : ${myService.cartData[index].vat}');
    print('result : ${result}');
    await apiClient
        .editPrice(await UserPref().getToken(), int.parse(id), productId, int.parse(quantityController.text), result, priceController.text,
            discountController.text)
        .then((value) async {
      if (value.status == true) {
        print('Added to cart : ${value.message}');
        if (callProductApi) {
          await myService.getCartList();
        }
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

  ///delete from cart
  Future<void> submitOrder() async {
    showLoader.value = true;
    DateTime now = DateTime.now();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();

    String formattedDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} "
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";

    var orderDetails = {"date": formattedDate, "customer": id, "note": noteController.text, "status": "pending"};

    var apiClient = ApiClient();
    print("submitOrder : ${orderDetails}");
    await apiClient.submitOrder(await UserPref().getToken(), orderDetails).then((value) async {
      if (value["status"] == "success") {
        print('submitOrder : ${value["message"]}');
        showSnackbar('Done', value["message"] ?? '');
        showLoader.value = false;
        Get.offAllNamed(
          Routes.NEW_ORDER,
        );
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value["message"] ?? '');
        print('INSIDE ELSE submitOrder : ${value["message"]}');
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
      print("INSIDE ERROR submitOrder : ${error.toString()}");
    });
  }
}
