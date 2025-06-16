import 'package:aryanherbals/app/utils/user_preferences.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../data/provider/getCustomer_response.dart';
import '../../networking/api_client.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class NewOrderController extends GetxController {
  var showLoader = false.obs;
  RxList<GetCustomersData> customerList = <GetCustomersData>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    print("Init called");
    await getCustomers();
  }

  Future<void> getCustomers() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    var token = await UserPref().getToken();
    await apiClient.getCustomers(token).then((value) {
      if (value.status == true) {
        customerList.value = value.data ?? [];
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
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
      }    });
  }

  Future<void> searchCustomerApi(String key) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.searchCustomer(await UserPref().getToken(), key).then((value) {
      if (value.status == true) {
        customerList.value = value.data ?? [];
        showLoader.value = false;
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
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
      }    });
  }
}
