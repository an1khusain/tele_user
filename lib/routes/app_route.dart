import 'package:get/get.dart';
import 'package:tele_user/pages/cart_view_page.dart';
import 'package:tele_user/pages/dashboard_page.dart';

import '../pages/check_out_page.dart';
import '../pages/login.dart';
import '../pages/view_telescope.dart';

class AppRoute {
  static const login = '/login';
  static const dashBoard = '/dashboard';

  static final routes = [
    GetPage(name: '/login', page: () => Login()),
    GetPage(name: '/dashboard', page: () => DashboardPage()),
    GetPage(name: '/view-tele', page: () => ViewTelescope()),
    GetPage(name: '/cart-view', page: () => CartViewPage()),
    GetPage(name: '/cart-view', page: () => CartViewPage()),
    GetPage(name: '/check-out', page: () => CheckOutPage()),
  ];
}