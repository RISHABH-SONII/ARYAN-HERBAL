import 'dart:io';

import 'package:aryanherbals/app/utils/user_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/provider/getCart_Response.dart';
import '../networking/api_client.dart';
import '../widgets/mySnackbar.dart';

class MyService extends GetxService {
  RxList<CartData> cartData = <CartData>[].obs;
  var showLoader = false.obs;
  RxString isSalesManLoggedIn = ''.obs;
  RxInt cartLength = 0.obs;
  var totalPrice = 0.0.obs;
  var totalVatPrice = 0.0.obs;
  var netUnitTotalPrice = 0.0.obs;
  RxString userName = ''.obs;
  RxString userEmail = ''.obs;
  RxString userProfileImage = ''.obs;
  var isDownloading = false.obs;
  var downloadProgress = 0.0.obs;
  Dio dio = Dio();

  String formatDateTime(String dateTimeString) {
    DateTime dateTime = DateTime.parse(dateTimeString);

    // Map of month numbers to month names
    const monthNames = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];

    // Extracting month name, day, and year
    String monthName = monthNames[dateTime.month - 1];
    int day = dateTime.day;
    int year = dateTime.year;

    // Construct the desired date format
    return '$monthName $day, $year';
  }

  Future<void> launchMyUrl({required String url}) async {
    final Uri urlParsed = Uri.parse(url);

    if (await canLaunchUrl(urlParsed)) {
      await launchUrl(urlParsed);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> getCartList() async {
    showLoader.value = true;
    //var cookie = "PHPSESSID=q51ajfi90crecg9vpijtgmqf8p";
    print('TOKEN : ${await UserPref().getToken()}');
    String id = isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    var apiClient = ApiClient();
    await apiClient.getCart(await UserPref().getToken(), id).then((value) {
      print('Value : $value');
      if (value.status == true) {
        print("hdaghdahgdahdj${value.data}");
        print('getProductDetails Successful : ${value.message}');
        cartData.value = value.data ?? [];
        print('Cart Length : ${cartData.value.length}');
        cartLength.value = value.totalItems ?? 0;
        totalPrice.value = (value.grossTotalPrice ?? 0).toDouble();
        totalVatPrice.value = (value.totalVatPrice ?? 0.0).toDouble();
        netUnitTotalPrice.value = (value.subTotalPrice ?? 0).toDouble();
        print("skjkjskjskjkjsjksjk${totalVatPrice}");
        // myService.totalPrice.value = cartData.value.fold(0, (previousValue, element) => previousValue + double.parse(element.price ?? '0'));
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE : ${value.message}');
      }
    }); /*.onError((error, stackTrace) {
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
    });*/
  }

  Future<void> downloadPdf(pdfUrl, BuildContext context) async {
    isDownloading.value = true;
    try {
      final dir = Directory('/storage/emulated/0/Download');
      DateTime _now = DateTime.now();
      String name = '${_now.hour}_${_now.minute}_${_now.second}.pdf';
      final filePath = "${dir.path}/$name";

      await dio.download(
        pdfUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            downloadProgress.value = received / total;
          }
        },
      );
      isDownloading.value = false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("PDF downloaded to $filePath")),
      );
    } catch (e) {
      isDownloading.value = false;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to download PDF")),
      );

      print(e);
    }
  }
}
