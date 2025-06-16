import 'package:aryanherbals/app/modules/new_order_module/new_order_controller.dart';
import 'package:get/get.dart';

class NewOrderBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(NewOrderController());
  }
}
