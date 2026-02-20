import 'package:get/get.dart';
import 'package:tele_user/pages/cart_view_page.dart';
import 'package:tele_user/pages/dashboard_page.dart';
import '../pages/check_out_page.dart';
import '../pages/login.dart';
import '../pages/view_telescope.dart';

class AppRoute {
  static const login = '/login';
  static const dashBoard = '/dashboard';
  static const viewTele = '/view-tele';
  static const cartView = '/cart-view';
  static const checkOut = '/check-out';

  static final routes = [
    GetPage(name: login, page: () => Login()),
    GetPage(name: dashBoard, page: () => DashboardPage()),
    GetPage(name: viewTele, page: () => ViewTelescope()),
    GetPage(name: cartView, page: () => CartViewPage()),
    GetPage(name: checkOut, page: () => CheckOutPage()),
  ];
}