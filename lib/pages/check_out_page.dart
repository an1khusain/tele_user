import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/cart_controller.dart';
import 'package:tele_user/controllers/order_controller.dart';
import 'package:tele_user/controllers/user_controller.dart';
import 'package:tele_user/models/order_model.dart';
import 'package:tele_user/models/user_address.dart';
import 'package:tele_user/utils/constants.dart';
import 'package:tele_user/utils/helper_functions.dart';

class CheckOutPage extends StatefulWidget {
  const CheckOutPage({super.key});

  @override
  State<CheckOutPage> createState() => _CheckOutPageState();
}

class _CheckOutPageState extends State<CheckOutPage> {
  final CartController _cartController = Get.put(CartController());
  final OrderController _orderController = Get.put(OrderController());
  final UserController _userController = Get.put(UserController());
  String groupValue = PaymentSystem.cod;
  String? city;
  final TextEditingController _streetController = .new();
  final TextEditingController _zipController = .new();

  @override
  void didChangeDependencies() {
    _setAddress();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Place')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Product Information', style: TextStyle(fontSize: 18)),
          buildItemInfoSection(),
          buildTotalAmountSection(),
          SizedBox(height: 15),
          Text('Delivery Information', style: TextStyle(fontSize: 18)),
          buildAddressSection(),
          SizedBox(height: 15),
          Text('Payment method', style: TextStyle(fontSize: 18)),
          buildPaymentMethodSection(),
          Spacer(),
          buildPlaceOrderButton(),
        ],
      ),
    );
  }

  Padding buildPlaceOrderButton() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Center(
        child: ElevatedButton(
          onPressed: () async {
            _saveOrder();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.secondary,
          ),
          child: Text('Place Order'),
        ),
      ),
    );
  }

  buildItemInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GetBuilder<CartController>(
          builder: (context) {
            return Column(
              children: _cartController.cartList
                  .map(
                    (cartModel) => ListTile(
                      title: Text(
                        cartModel.telescopeModel,
                        style: TextStyle(fontSize: 20),
                      ),
                      trailing: Text(
                        '${cartModel.quantity} x ${cartModel.price}',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
    );
  }

  buildTotalAmountSection() {
    return Card(
      child: ListTile(
        title: Text('Total Amount', style: TextStyle(fontSize: 20)),
        trailing: Text(
          '$currencySymbol${_cartController.subTotal().toStringAsFixed(2)}',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }

  Widget buildAddressSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _streetController,
              decoration: InputDecoration(hintText: 'Street Address'),
            ),
            TextField(
              controller: _zipController,
              decoration: InputDecoration(hintText: 'Zip Code'),
            ),
            DropdownButton<String>(
              value: cities.contains(city) ? city : null,
              hint: Text('Select your city'),
              items: cities
                  .map(
                    (String city) =>
                        DropdownMenuItem<String>(
                      value: city,
                      child: Text(city),
                    ),
                  )
                  .toList(),
              onChanged: (String? value) {
                setState(() {
                  city = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  buildPaymentMethodSection() {
    return Card(
      child: Column(
        children: [
          RadioListTile<String>(
            title: Text('Cash on delivery'),
            value: PaymentSystem.cod,
            groupValue: groupValue,
            onChanged: (value) {
              setState(() {
                groupValue = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('Online Payment'),
            value: PaymentSystem.online,
            groupValue: groupValue,
            onChanged: (value) {
              setState(() {
                groupValue = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _streetController.dispose();
    _zipController.dispose();
    super.dispose();
  }

  void _saveOrder() async {
    if (_userController.appUser.value == null) {
      showMsg(context, 'User info not loaded yet');
      return;
    }
    if (_streetController.text.isEmpty) {
      showMsg(context, 'Provide the street address');
      return;
    }
    if (_zipController.text.isEmpty) {
      showMsg(context, 'Provide the Zip code');
      return;
    }
    if (city == null) {
      showMsg(context, 'Provide the city');
      return;
    }
    EasyLoading.show(status: 'Please wait');

    final userAddress = UserAddress(
      streetAddress: _streetController.text,
      city: city!,
      postalCode: _zipController.text,
    );
    final appUser = _userController.appUser.value;
    appUser!.userAddress = userAddress;

    final order = OrderModel(
      orderId: generateOrderId,
      appUser: appUser,
      orderStatus: OrderSystem.pending,
      paymentMethod: groupValue,
      totalAmount: _cartController.subTotal(),
      orderTime: Timestamp.fromDate(DateTime.now()),
      itemDetails: _cartController.cartList,
    );
    try {
      await _orderController.saveOrder(order);
      await _cartController.clearCart();
      EasyLoading.dismiss();
      Get.snackbar('Order Place', 'Successfully');
      Get.toNamed('/dashboard');
    } catch (error) {
      print(error);
    }
  }

  void _setAddress() {
    final appUser = _userController.appUser;
    if (appUser.value != null && appUser.value!.userAddress != null) {
      final address = appUser.value!.userAddress!;
      _streetController.text = address.streetAddress;
      _zipController.text = address.postalCode;
      city = address.city;
    }
  }
}
