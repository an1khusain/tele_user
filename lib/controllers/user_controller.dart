import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:tele_user/DB/db_helper.dart';
import 'package:tele_user/auth/auth_service.dart';
import 'package:tele_user/models/app_user.dart';
import 'package:tele_user/models/user_address.dart';

class UserController extends GetxController {

  // Reactive user (nullable)
  final Rxn<AppUser> appUser = Rxn<AppUser>();

  Future<void> addUser({
    required User user,
    String? name,
    String? phone,
    UserAddress? userAddress,
  }) async {
    final newUser = AppUser(
      uid: user.uid,
      emailAddress: user.email!,
      userName: name,
      phone: phone,
      onUserCreation: Timestamp.fromDate(user.metadata.creationTime!),
    );
    await DbHelper.addUser(newUser);
    appUser.value = newUser;
  }

  StreamSubscription<DocumentSnapshot>? _userSubscription;

  void getUserInfo() {
    final user = AuthService.currentUser;
    if (user == null) return;

    _userSubscription?.cancel();
    _userSubscription = DbHelper.getUserInfo(user.uid).listen((event) {
      if (event.exists && event.data() != null) {
        appUser.value = AppUser.fromJson(event.data()!);
      }
    });
  }
  void cancelUser() {
    _userSubscription?.cancel();
    _userSubscription = null;
    appUser.value = null;
  }

  Future<bool> doesUserExist(String uid) =>
      DbHelper.doesUserExist(uid);


  @override
  void onInit() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        getUserInfo();
      } else {
        appUser.value = null;
      }
    });
    super.onInit();
  }

  @override
  void onClose() {
    _userSubscription?.cancel();
    super.onClose();
  }
}