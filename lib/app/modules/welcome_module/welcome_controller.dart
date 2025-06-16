import 'package:get/get.dart';

import '../../utils/user_preferences.dart';

class WelcomeController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<void> saveUserDetails() async {
    var userID = await UserPref().getUserID();
    if (userID == '' && userID == null) {}
  }
}
