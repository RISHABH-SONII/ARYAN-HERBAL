import 'package:aryanherbals/app/modules/open_pdf/open_pdf_bindings.dart';
import 'package:aryanherbals/app/modules/open_pdf/open_pdf_screen.dart';
import 'package:get/get.dart';

import '../../app/modules/cart_module/cart_bindings.dart';
import '../../app/modules/cart_module/cart_page.dart';
import '../../app/modules/dashboard_module/dashboard_bindings.dart';
import '../../app/modules/dashboard_module/dashboard_page.dart';
import '../../app/modules/login_module/login_bindings.dart';
import '../../app/modules/login_module/login_page.dart';
import '../../app/modules/my_order_module/my_order_bindings.dart';
import '../../app/modules/my_order_module/my_order_page.dart';
import '../../app/modules/new_customer_module/new_customer_bindings.dart';
import '../../app/modules/new_customer_module/new_customer_page.dart';
import '../../app/modules/new_order_module/new_order_bindings.dart';
import '../../app/modules/new_order_module/new_order_page.dart';
import '../../app/modules/notifiications_module/notifiications_bindings.dart';
import '../../app/modules/notifiications_module/notifiications_page.dart';
import '../../app/modules/order_history_module/order_history_bindings.dart';
import '../../app/modules/order_history_module/order_history_page.dart';
import '../../app/modules/product_details_module/product_details_bindings.dart';
import '../../app/modules/product_details_module/product_details_page.dart';
import '../../app/modules/products_module/products_bindings.dart';
import '../../app/modules/products_module/products_page.dart';
import '../../app/modules/profile_module/profile_bindings.dart';
import '../../app/modules/profile_module/profile_page.dart';
import '../../app/modules/welcome_module/welcome_bindings.dart';
import '../../app/modules/welcome_module/welcome_page.dart';

part './app_routes.dart';
/**
 * GetX Generator - fb.com/htngu.99
 * */

abstract class AppPages {
  static final pages = [
    GetPage(
      name: Routes.WELCOME,
      page: () => const WelcomePage(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.DASHBOARD,
      page: () => const DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.NEW_ORDER,
      page: () => const NewOrderPage(),
      binding: NewOrderBinding(),
    ),
    GetPage(
      name: Routes.PRODUCTS,
      page: () => const ProductsPage(),
      binding: ProductsBinding(),
    ),
    GetPage(
      name: Routes.PRODUCT_DETAILS,
      page: () => const ProductDetailsPage(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: Routes.ORDER_HISTORY,
      page: () => const OrderHistoryPage(),
      binding: OrderHistoryBinding(),
    ),
    GetPage(
      name: Routes.NOTIFIICATIONS,
      page: () => const NotificationsPage(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfilePage(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: Routes.MY_ORDER,
      page: () => const MyOrderPage(),
      binding: MyOrderBinding(),
    ),
    GetPage(
      name: Routes.NEW_CUSTOMER,
      page: () => const NewCustomerPage(),
      binding: NewCustomerBinding(),
    ),
    GetPage(
      name: Routes.CART,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.openPdf,
      page: () => const OpenPdfScreen(),
      binding: OpenPdfBindings(),
    ),
  ];
}
