import 'dart:convert';

import 'package:aryanherbals/app/data/provider/getProducts_Response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/provider/getCategory_Response.dart';
import '../../networking/api_client.dart';
import '../../utils/myService.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class ProductsController extends GetxController with GetSingleTickerProviderStateMixin {
  final myService = Get.find<MyService>();
  var customerName = ''.obs;
  RxList<ProductsData> productList = <ProductsData>[].obs;
  RxList<CategoryData> categoryList = <CategoryData>[].obs;
  RxList<Subcategory> subCategoryList = <Subcategory>[].obs;
  var showLoader = false.obs;
  late TabController tabController;
  var selectedSubCategory = 0.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    customerName.value = Get.arguments;
    await getCategories();
    tabController = TabController(length: categoryList.length, vsync: this);
    categoryList.listen((_) {
      tabController = TabController(length: categoryList.length, vsync: this);
      update();
    });
    await getProducts(categoryList[0].id, "");
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        selectedSubCategory.value = 0;
        getProducts(categoryList[tabController.index].id, "");
      }
    });
  }

  Future<void> getProducts(var categoryId, var subCategoryId) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    var customerID = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    await apiClient.getProducts(await UserPref().getToken(), customerID, categoryId, subCategoryId).then((value) async {
      if (value.status == true) {
        print('getProducts Successful : ${value.message}');
        productList.value = value.data ?? [];
        myService.cartLength.value = value.itemsInCart ?? 0;
        // await myService.getCartList();
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE : ${value.message}');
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
      print("INSIDE ERROR : ${error.toString()}");
    });
  }

  Future<void> getCategories() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.getCategories(await UserPref().getToken()).then((value) async {
      if (value.status == true) {
        print('getCategories Successful : ${value.data}');
        categoryList.value = value.data ?? [];
        subCategoryList.value = value.data?[0].subcategory ?? [];
        subCategoryList.value.insert(0, Subcategory(name: "All", categoryId: "", id: "", code: "", image: ""));
        print("SubCategory1 : ${categoryList[0].subcategory?[0].name}");
        print("SubCategory2 : ${categoryList[0].subcategory?[1].name}");
        print("SubCategory3 : ${categoryList[0].subcategory?[2].name}");
        print("------------------------------------------------------");
        print("SubCategory1 : ${categoryList[1].subcategory?[0].name}");
        print("SubCategory2 : ${categoryList[1].subcategory?[1].name}");
        print("SubCategory3 : ${categoryList[1].subcategory?[2].name}");
        update();
        // if (categoryList.isNotEmpty) {
        //   tabController = TabController(length: categoryList.length, vsync: this);
        // }
        print("${jsonEncode(categoryList.value[0])}");
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE getCategories : ${value.message}');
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
      print("INSIDE ERROR getCategories : ${error.toString()}");
    });
  }

  Future<void> addToCart(int productId, int quantity, bool callProductApi, {int? subCategoryId}) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();

    await apiClient.addToCart(await UserPref().getToken(), int.parse(id), productId, quantity,"","","").then((value) {
      if (value.status == true) {
        print('Added to cart : ${value.message}');
        if (callProductApi) {
          getProducts(categoryList[tabController.index].id,subCategoryList[selectedSubCategory.value].id??"");
        }
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE Added to cart : ${value.message}');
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
      print("INSIDE ERROR Added to cart : ${error.toString()}");
    });
  }

  Future<void> removeFromCart(int productId, var categoryId) async {
    showLoader.value = true;
    String customerId = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();

    var apiClient = ApiClient();
    await apiClient.removeFromCart(await UserPref().getToken(), customerId, productId, 1).then((value) {
      if (value.status == true) {
        print('removed from cart : ${value.message}');
        getProducts(categoryId, "");
        showSnackbar('Message', value.message ?? '');
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE remove from cart : ${value.message}');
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
      print("INSIDE ERROR remove from cart : ${error.toString()}");
    });
  }
}
