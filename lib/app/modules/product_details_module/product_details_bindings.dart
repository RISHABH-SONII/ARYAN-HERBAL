import 'package:aryanherbals/app/modules/product_details_module/product_details_controller.dart';
import 'package:get/get.dart';

class ProductDetailsBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ProductDetailsController());
  }
}
