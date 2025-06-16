import 'package:aryanherbals/app/modules/welcome_module/welcome_controller.dart';
import 'package:get/get.dart';

class WelcomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(WelcomeController());
  }
}
