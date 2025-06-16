import 'package:aryanherbals/app/utils/myService.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: Routes.WELCOME,
      getPages: AppPages.pages,
      initialBinding: BindingsBuilder(() {
        Get.put(MyService());
      }),
    );
  }
}
