// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartModel _$CartModelFromJson(Map<String, dynamic> json) => _CartModel(
  telescopeId: json['telescopeId'] as String,
  telescopeModel: json['telescopeModel'] as String,
  price: json['price'] as num,
  avrRating: (json['avrRating'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$CartModelToJson(_CartModel instance) =>
    <String, dynamic>{
      'telescopeId': instance.telescopeId,
      'telescopeModel': instance.telescopeModel,
      'price': instance.price,
      'avrRating': instance.avrRating,
    };
