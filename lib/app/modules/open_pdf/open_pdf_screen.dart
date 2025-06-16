import 'package:aryanherbals/app/modules/open_pdf/open_pdf_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../utils/strings.dart';
import '../../widgets/customAppBar.dart';

class OpenPdfScreen extends GetView<OpenPdfController> {
  const OpenPdfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: invoice,
        showBackButton: true,
        actions: [
          Obx(
            () => controller.service.isDownloading.value
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 15,
                          height: 15,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "${(controller.service.downloadProgress.value * 100).toStringAsFixed(0)} % Downloaded",
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ],
                    ),
                  )
                : InkWell(
                    onTap: () => controller.service.downloadPdf(controller.url.value, context),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Icon(
                        Icons.download,
                        color: Colors.white,
                      ),
                    ),
                  ),
          )
        ],
      ),
      body: Obx(() => controller.url.value.isNotEmpty && controller.token.isNotEmpty
          ? SfPdfViewer.network(
              enableTextSelection: true,
              controller.url.value,
              onDocumentLoadFailed: (details) {},
            )
          : const SizedBox(child: Center(child: CircularProgressIndicator(color: Colors.green)))),
    );
  }
}
