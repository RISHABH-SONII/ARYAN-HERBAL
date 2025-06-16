import 'package:aryanherbals/app/utils/myService.dart';
import 'package:aryanherbals/app/utils/user_preferences.dart';
import 'package:get/get.dart';

class OpenPdfController extends GetxController {
  RxString token = "".obs;
  RxString url = ''.obs;
  final service = Get.find<MyService>();
  var defaultUrl = 'https://aryanuk.com/sma/api/sales-pdf/560';
  @override
  Future<void> onInit() async {
    url.value = Get.arguments[0];
    token.value = await UserPref().getToken();

    print("URL : $url    TOKEN: ${token}");
    super.onInit();
  }
}
