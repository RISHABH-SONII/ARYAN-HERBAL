import 'package:aryanherbals/app/modules/order_history_module/order_history_controller.dart';
import 'package:get/get.dart';

class OrderHistoryBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(OrderHistoryController());
  }
}
