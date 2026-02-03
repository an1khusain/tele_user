import 'package:freezed_annotation/freezed_annotation.dart';
part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@unfreezed
abstract class CartModel with _$CartModel {
  factory CartModel ({
    required String telescopeId,
    required String telescopeModel,
    required num price,
    @Default(0.0) double avrRating
}) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);
}