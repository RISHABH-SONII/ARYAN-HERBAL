import 'package:aryanherbals/app/modules/my_order_module/my_order_controller.dart';
import 'package:get/get.dart';

class MyOrderBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(MyOrderController());
  }
}
