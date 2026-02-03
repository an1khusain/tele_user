import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tele_user/models/user_address.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model_converters/timestamp.dart';
part 'app_user.freezed.dart';
part 'app_user.g.dart';

@unfreezed
abstract class AppUser with _$AppUser {
  @JsonSerializable(explicitToJson: true)
  factory AppUser({
    required String uid,
    required String emailAddress,
    UserAddress? userAddress,
    String? userName,
    String? phone,
    @TimestampConverter() Timestamp? onUserCreation
}) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
    _$AppUserFromJson(json);
}