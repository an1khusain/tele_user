import 'package:get/get.dart';

import '../models/cart_model.dart';

class CartController extends GetxController {
  List<CartModel> cartList = [];


  bool isTelescopeInCart(String id) {
    bool tag = false;
    for (final cartModel in cartList) {
      if (cartModel.telescopeId == id) {
        tag = true;
        break;
      }
    }
    return tag;
  }
}