import 'dart:io';

import 'package:aryanherbals/app/utils/myService.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/provider/getOrderHistory_Response.dart';
import '../../networking/api_client.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class OrderHistoryController extends GetxController {
  var showLoader = false.obs;
  final myService = Get.find<MyService>();
  RxList<OrderHistoryData> orderHistoryData = <OrderHistoryData>[].obs;
  dynamic argumentData = Get.arguments;
  var token = "";

  @override
  Future<void> onInit() async {
    super.onInit();
    if (argumentData == null) {
      await getOrderHistory();
    } else {
      await getSingleOrderHistory(argumentData);
    }
  }

  Future<void> getSingleOrderHistory(int customerID) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    String id = myService.isSalesManLoggedIn.value == 'salesperson' ? await UserPref().getCustomerID() : await UserPref().getUserID();
    await apiClient.getSingleOrderHistory(await UserPref().getToken(), int.parse(id)).then((value) {
      if (value.status == true) {
        print('getSingleOrderHistory Successful : ${value.message}');
        orderHistoryData.value = value.data ?? [];
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE getSingleOrderHistory : ${value.message}');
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
      print("INSIDE ERROR getSingleOrderHistory : ${error.toString()}");
    });
  }

  Future<void> getOrderHistory() async {
    showLoader.value = true;
    token = await UserPref().getToken();
    var apiClient = ApiClient();
    await apiClient.getOrderHistory(await UserPref().getToken()).then((value) {
      if (value.status == true) {
        print('getOrderHistory Successful : ${value.message}');
        orderHistoryData.value = value.data ?? [];
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE getOrderHistory : ${value.message}');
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
      print("INSIDE ERROR getOrderHistory : ${error.toString()}");
    });
  }

  Future<void> launchPdfUrl(url, token) async {
    final Uri parsedUrl = Uri.parse(url);
    if (!await launchUrl(parsedUrl, webViewConfiguration: WebViewConfiguration(headers: {"Authorization": token}))) {
      throw Exception('Could not launch $parsedUrl');
    }
  }

  void downloadPDF(String url) async {
    String fileName = 'quote_87.pdf'; // Change if needed

    String? filePath = await downloadFile(url, fileName);
    if (filePath != null) {
      print("File downloaded to: $filePath");
      // Here you can show the file path or open it with a PDF viewer
    } else {
      print("Failed to download the file.");
    }
  }

  static Future<String> get _localPath async {
    final String directory = await getExternalDocumentPath();
    return directory;
  }

  static Future<String> getExternalDocumentPath() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }

    Directory _directory;
    if (Platform.isAndroid) {
      _directory = Directory("/storage/emulated/0/Download");
    } else {
      _directory = await getApplicationDocumentsDirectory();
    }

    final exPath = _directory.path;
    await Directory(exPath).create(recursive: true);
    return exPath;
  }

  Future<String?> downloadFile(String url, String fileName) async {
    Dio dio = Dio();

    try {
      // Get the external document directory for saving the file
      String localPath = await _localPath;
      String filePath = "$localPath/$fileName";

      // Download the file
      await dio.download(url, filePath);
      return filePath;
    } catch (e) {
      print("Error downloading file: $e");
      return null;
    }
  }
}
