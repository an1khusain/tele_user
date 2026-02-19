import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:tele_user/DB/db_helper.dart';
import 'package:tele_user/auth/auth_service.dart';
import 'package:tele_user/models/app_user.dart';
import 'package:tele_user/models/user_address.dart';

class UserController extends GetxController {
  AppUser? appUser;

  Future<void> addUser({
    required User user,
    String? name,
    String? phone,
    UserAddress? userAddress,
  }) {
    final appUser = AppUser(
      uid: user.uid,
      emailAddress: user.email!,
      userName: user.displayName,
      phone: user.phoneNumber,
      onUserCreation: Timestamp.fromDate(user.metadata.creationTime!),
    );
    return DbHelper.addUser(appUser);
  }

  getUserInfo() {
    final user = AuthService.currentUser;
    if (user != null) return;
    return DbHelper.getUserInfo(AuthService.currentUser!.uid).listen((event) {
      if (event.exists && event.data() != null) {
        appUser = AppUser.fromJson(event.data()!);
        update();
      }
    });
  }

  Future<bool> doesUserExist(String uid) => DbHelper.doesUserExist(uid);

  @override
  void onInit() {
    getUserInfo();
    super.onInit();
  }
}
