import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/cart_controller.dart';
import 'package:tele_user/utils/colors.dart';
import 'package:tele_user/utils/constants.dart';
import '../custom_widgets/cart_item_view.dart';

class CartViewPage extends StatefulWidget {
  const CartViewPage({super.key});

  @override
  State<CartViewPage> createState() => _CartViewPageState();
}

class _CartViewPageState extends State<CartViewPage> {
  final CartController _cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Cart'), centerTitle: true),
      body: GetBuilder<CartController>(
        builder: (_) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _cartController.cartList.length,
                itemBuilder: (ctx, index) {
                  final model = _cartController.cartList[index];
                  return CartItemView(cartModel: model);
                },
              ),
            ),
            Card(
              child: Row(
                  children: [
                    Expanded(child: Text('Sub Total: $currencySymbol${_cartController.subTotal().toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge,)),
                    OutlinedButton(onPressed: () {
                      Get.toNamed('/check-out');
                    },
                        child: Text('Check Out'))
                  ]

              ),
            )
          ],
        ),
      ),
    );
  }
}
