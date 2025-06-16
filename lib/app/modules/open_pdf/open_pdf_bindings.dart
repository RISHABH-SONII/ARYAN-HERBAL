import 'package:aryanherbals/app/modules/open_pdf/open_pdf_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class OpenPdfBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(OpenPdfController());
  }
}
