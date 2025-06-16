import 'package:aryanherbals/app/data/provider/getNotification_Response.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../networking/api_client.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';
import '../../widgets/sessionExpiryDialog.dart';

class NotificationsController extends GetxController {
  var showLoader = false.obs;
  RxList<NotificationsData> notificationsData = <NotificationsData>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await getNotifications();
  }

  Future<void> getNotifications() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient.getNotifications(await UserPref().getToken()).then((value) {
      if (value.status == true) {
        notificationsData.value = value.data ?? [];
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
      }
    });
  }

  String? convertDateToHHMM(String dateTime) {
    DateTime now = DateTime.parse(dateTime);
    DateTime formattedDateTime = DateTime.now();
    int years = formattedDateTime.year - now.year;
    int months = formattedDateTime.month - now.month;
    int days = formattedDateTime.day - now.day;
    int hours = formattedDateTime.hour - now.hour;
    int minutes = formattedDateTime.minute - now.minute;

    if (minutes < 0) {
      minutes += 60;
      hours--;
    }
    if (hours < 0) {
      hours += 24;
      days--;
    }
    if (days < 0) {
      months--;
      int prevMonth = (formattedDateTime.month - 1) < 1 ? 12 : (formattedDateTime.month - 1);
      DateTime previousMonthDate = DateTime(formattedDateTime.year, prevMonth + 1, 0);
      days += previousMonthDate.day;
    }
    if (months < 0) {
      months += 12;
      years--;
    }

    String formattedDifference =
        '${years == 0 ? "" : "$years years,"} ${months == 0 ? "" : "$months months,"} ${days == 0 ? "" : "$days days,"} ${hours == 0 ? "" : "$hours hours,"} ${minutes == 0 ? "" : "$minutes minutes"}';

    print('Difference: $formattedDifference');
    return formattedDifference;
  }
}
