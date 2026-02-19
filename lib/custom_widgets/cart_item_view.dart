import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/cart_controller.dart';
import 'package:tele_user/models/cart_model.dart';
import 'package:tele_user/utils/constants.dart';

class CartItemView extends StatelessWidget {
  final CartModel cartModel;

  const CartItemView({super.key, required this.cartModel});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: CachedNetworkImage(
              height: 70,
              width: 70,
              imageUrl: cartModel.imageUrl,
              placeholder: (ctx, url) =>
              const Center(child: CircularProgressIndicator()),
              errorWidget: (ctx, url, error) => const Icon(Icons.error),
            ),
            title: Text(cartModel.telescopeModel),
            subtitle: Text('Unit Price : $currencySymbol${cartModel.price}'),
            trailing: IconButton(onPressed: () {
              cartController.removeFromCart(cartModel.telescopeId);
            }, icon: Icon(Icons.delete, color: Colors.red,)),
          ),
          Row(children: [
            Text('$currencySymbol${cartController.priceWithQuantity(cartModel).toStringAsFixed(2)}', style: TextStyle(fontSize: 20),),
            Spacer(),
            IconButton(onPressed: () {
              cartController.decreaseQuantity(cartModel);
            }, icon: Icon(Icons.remove_circle_outlined, size: 20,)),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text('${cartModel.quantity}', style: TextStyle(fontSize: 20),),
            ),
            IconButton(onPressed: () {
              cartController.increaseQuantity(cartModel);
            }, icon: Icon(Icons.add_circle_outlined, size: 20,)),
          ],)
        ],
      ),
    );
  }
}
