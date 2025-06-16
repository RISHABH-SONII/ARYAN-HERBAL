import 'package:aryanherbals/app/modules/new_customer_module/new_customer_controller.dart';
import 'package:get/get.dart';

class NewCustomerBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(NewCustomerController());
  }
}
