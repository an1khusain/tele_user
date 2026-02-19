import 'package:get/get.dart';
import 'package:tele_user/DB/db_helper.dart';
import 'package:tele_user/models/order_model.dart';

class OrderController extends GetxController {
  List<OrderModel> orderList = [];

  Future<void> saveOrder(OrderModel order) async {
    return DbHelper.saveOrder(order);
  }


}
