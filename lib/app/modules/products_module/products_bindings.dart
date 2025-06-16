import 'package:aryanherbals/app/modules/products_module/products_controller.dart';
import 'package:get/get.dart';
/**
 * GetX Template Generator - fb.com/htngu.99
 * */

class ProductsBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ProductsController());
  }
}
