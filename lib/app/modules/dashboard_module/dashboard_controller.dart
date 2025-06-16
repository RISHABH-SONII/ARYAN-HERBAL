import 'package:aryanherbals/app/routes/app_pages.dart';
import 'package:aryanherbals/app/utils/myService.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/provider/myitems.dart';
import '../../networking/api_client.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class DashboardController extends GetxController {
  List<MyItem> filteredItems = [];
  var showLogoutLoader = false.obs;
  final myService = Get.find<MyService>();

  final List<MyItem> items = [
    MyItem(name: 'New Order', imagePath: 'assets/images/Group 231.png', circleColor: const Color(0xffE6F2EA)),
    MyItem(
        name: 'Order '
            'History',
        imagePath: 'assets/images/material-symbols_history.png',
        circleColor: const Color(0xffFFE9E5)),
    MyItem(name: 'Profile', imagePath: 'assets/images/Vector.png', circleColor: const Color(0xffFFF6E3)),
    MyItem(name: 'Notification', imagePath: 'assets/images/ri_notification-line.png', circleColor: const Color(0xffFBF1FF)),
    MyItem(name: 'Logout', imagePath: 'assets/images/material-symbols_logout.png', circleColor: const Color(0xffF2EFEB)),
  ];

  @override
  Future<void> onInit() async {
    super.onInit();
    //await getUserRole();
    filteredItems = myService.isSalesManLoggedIn.value == 'salesperson'
        ? items.where((element) => element.name != 'Profile').toList()
        : items.where((element) => element.name != 'Order History').toList();
  }

  Future<void> logoutUser() async {
    showLogoutLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.logoutUser(await UserPref().getToken()).then((value) async {
      if (value.status == true) {
        await UserPref().deleteUserDetails();
        Get.offAllNamed(Routes.WELCOME);
        showLogoutLoader.value = false;
      } else {
        showLogoutLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
      }
    }).onError((error, stackTrace) {
      showLogoutLoader.value = false;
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

  Future<void> getUserRole() async {
    myService.isSalesManLoggedIn.value = await UserPref().getUserRole();
  }
}
