import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tele_user/auth/auth_service.dart';

getFormattedTime(DateTime dt, {String pattern = 'dd/MM/YYYY'}) =>
    DateFormat(pattern).format(dt);

String get generateOrderId =>
    'MYS_${getFormattedTime(DateTime.now(), pattern: 'yyyyMMdd_HH:mm:ss')}';

showMsg(BuildContext context, String msg) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

showDia({required BuildContext context, required String title, required String body, required String ac1, required String ac2}) {
  return showDialog(context: context, builder: (context) => AlertDialog(
    title: Text(title),
    content: Text(body),
    actions: [
      TextButton(onPressed: () {
        Navigator.pop(context);
      }, child: Text(ac1, style: TextStyle(color: Colors.black),)),
      TextButton(onPressed: () {
        AuthService.logout().then((onValue) => Get.toNamed('/login'));
      }, child: Text(ac2, style: TextStyle(color: Colors.redAccent),)),
    ],
  ));
}

String priceAfterDiscount(num price, num discount) =>
    (price - (price * discount / 100)).toStringAsFixed(2);