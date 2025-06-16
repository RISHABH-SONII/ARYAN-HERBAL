import 'package:aryanherbals/app/modules/notifiications_module/notifiications_controller.dart';
import 'package:get/get.dart';

class NotificationsBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(NotificationsController());
  }
}
