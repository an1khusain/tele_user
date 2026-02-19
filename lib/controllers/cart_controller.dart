import 'package:get/get.dart';
import 'package:tele_user/DB/db_helper.dart';
import 'package:tele_user/auth/auth_service.dart';
import 'package:tele_user/models/telescope.dart';
import 'package:tele_user/utils/helper_functions.dart';
import '../models/cart_model.dart';

class CartController extends GetxController {
  List<CartModel> cartList = [];

  @override
  void onInit() {
    getAllCartItems();
    super.onInit();
  }


  getAllCartItems() {
    DbHelper.getAllCartItems(AuthService.currentUser!.uid).listen((snapshot) {
      cartList = List.generate(
        snapshot.docs.length,
            (index) => CartModel.fromJson(snapshot.docs[index].data()),
      );
      update();
    });
  }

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

  Future<void> addToCart(Telescope telescope) {
    final cartModel = CartModel(
        telescopeId: telescope.id!,
        telescopeModel: telescope.model,
        price: num.parse(priceAfterDiscount(telescope.price, telescope.discount)),
        imageUrl: telescope.thumbnail.downloadUrl);
    return DbHelper.addToCart(cartModel, AuthService.currentUser!.uid);
  }

  Future<void> removeFromCart(String teleId) {
    return DbHelper.removeFromCart(teleId, AuthService.currentUser!.uid);
  }

  void increaseQuantity(CartModel model) {
    model.quantity += 1;
    DbHelper.updateCartQuantity(AuthService.currentUser!.uid, model);
  }

  void decreaseQuantity(CartModel model) {
    if (model.quantity > 1) {
      model.quantity -= 1;
      DbHelper.updateCartQuantity(AuthService.currentUser!.uid, model);
    }
  }

  num priceWithQuantity(CartModel model) => model.price * model.quantity;

  num subTotal() {
    num total = 0;
    for (final model in cartList) {
      total += priceWithQuantity(model);
    }
    return total;
  }

  Future<void> clearCart() async {
    return DbHelper.clearCart(AuthService.currentUser!.uid, cartList);
  }
}