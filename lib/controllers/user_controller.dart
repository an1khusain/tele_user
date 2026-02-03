import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:tele_user/DB/db_helper.dart';
import 'package:tele_user/models/app_user.dart';
import 'package:tele_user/models/user_address.dart';

class UserController extends GetxController {
  Future<void> addUser({
    required User user,
    String? name,
    String? phone,
    UserAddress? userAddress,
  }) {
    final appUser = AppUser(
      uid: user.uid,
      emailAddress: user.email!,
      userName: name,
      phone: phone,
      onUserCreation: Timestamp.fromDate(user.metadata.creationTime!),
    );
    return DbHelper.addUser(appUser);
  }

  Future<bool> doesUserExist(String uid) => DbHelper.doesUserExist(uid);
}
