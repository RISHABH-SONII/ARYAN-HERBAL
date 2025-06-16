import 'package:aryanherbals/app/utils/myService.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../data/provider/getOrderHistory_Response.dart';
import '../../networking/api_client.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class MyOrderController extends GetxController {
  RxInt tabIndex = 0.obs;
  var showLoader = false.obs;
  RxList<bool> pdfLoaders = <bool>[].obs; // List to track the loading state for each item.
  final myService = Get.find<MyService>();
  RxList<OrderHistoryData> orderHistoryData = <OrderHistoryData>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await getOrderHistory();
  }

  Future<void> getOrderHistory() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.getOrderHistory(await UserPref().getToken()).then((value) {
      if (value.status == true) {
        print('getOrderHistory Successful : ${value.message}');
        orderHistoryData.value = value.data ?? [];
        pdfLoaders.value = List.generate(orderHistoryData.length, (index) => false); // Initialize the loaders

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

  // void downloadPDF(int index,String url,String fileName) async {
  //   int currentMilliseconds = DateTime.now().millisecondsSinceEpoch;
  //   pdfLoaders[index] = true;
  //   String? filePath = await downloadFile(url, "${fileName}${currentMilliseconds}.pdf");
  //   if (filePath != null) {
  //     pdfLoaders[index] = false;
  //
  //     Get.snackbar("Download success", "",backgroundColor: Colors.green,colorText: Colors.white);
  //     print("File downloaded to: $filePath");
  //     // Here you can show the file path or open it with a PDF viewer
  //   } else {
  //     pdfLoaders[index] = false;
  //     Get.snackbar("Failed to download", "Try again later",backgroundColor: Colors.red,colorText: Colors.white);
  //
  //     print("Failed to download the file.");
  //   }
  // }

  // static Future<String> get _localPath async {
  //   final String directory = await getExternalDocumentPath();
  //   return directory;
  // }

  // static Future<String> getExternalDocumentPath() async {
  //   var status = await Permission.storage.status;
  //   if (!status.isGranted) {
  //     await Permission.storage.request();
  //   }
  //
  //   Directory _directory;
  //   if (Platform.isAndroid) {
  //     _directory = Directory("/storage/emulated/0/Download");
  //   } else {
  //     _directory = await getApplicationDocumentsDirectory();
  //   }
  //
  //   final exPath = _directory.path;
  //   await Directory(exPath).create(recursive: true);
  //   return exPath;
  // }

  // Future<String?> downloadFile(String url, String fileName) async {
  //   Dio dio = Dio();
  //
  //   try {
  //     // Get the external document directory for saving the file
  //     String localPath = await _localPath;
  //     String filePath = "$localPath/$fileName";
  //
  //     // Download the file
  //     await dio.download(url, filePath);
  //     return filePath;
  //   } catch (e) {
  //     print("Error downloading file: $e");
  //     return null;
  //   }
  // }
}
