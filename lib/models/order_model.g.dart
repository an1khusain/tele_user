// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  orderId: json['orderId'] as String,
  appUser: AppUser.fromJson(json['appUser'] as Map<String, dynamic>),
  orderStatus: json['orderStatus'] as String,
  paymentMethod: json['paymentMethod'] as String,
  totalAmount: json['totalAmount'] as num,
  orderTime: const TimestampConverter().fromJson(
    json['orderTime'] as Timestamp,
  ),
  itemDetails: (json['itemDetails'] as List<dynamic>)
      .map((e) => CartModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'appUser': instance.appUser.toJson(),
      'orderStatus': instance.orderStatus,
      'paymentMethod': instance.paymentMethod,
      'totalAmount': instance.totalAmount,
      'orderTime': const TimestampConverter().toJson(instance.orderTime),
      'itemDetails': instance.itemDetails.map((e) => e.toJson()).toList(),
    };
