import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_user/models/app_user.dart';

import '../models/brand.dart';
import '../models/telescope.dart';

class DbHelper {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String collectionUser = 'Users';
  static const String collectionTelescope = 'Telescopes';
  static const String collectionBrand = 'Brands';

  static Future<void> addUser(AppUser appUser) {
    return _db.collection(collectionUser)
        .doc(appUser.uid)
        .set(appUser.toJson());
  }

  static Future<bool> doesUserExist(String uid) async {
    final snapshot = await _db.collection(collectionUser).doc(uid).get();
    return snapshot.exists;
  }

  static Future<void> addBrand(Brand brand) async {
    final doc = _db.collection(collectionBrand).doc();
    brand.id = doc.id;
    return doc.set(brand.toJson());
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllBrands() {
    return _db.collection(collectionBrand).snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllTelescopes() =>
      _db.collection(collectionTelescope).snapshots();

  static Future<void> addTelescope(Telescope telescope) async {
    final doc = _db.collection(collectionTelescope).doc();
    telescope.id = doc.id;
    return doc.set(telescope.toJson());
  }

  static updateTelescopeField(String id, Map<String, dynamic> map) {
    return _db.collection(collectionTelescope).doc(id).update(map);
  }

  static Future<void> deleteTelescope(Telescope telescope) async {
    final doc = _db.collection(collectionTelescope).doc(telescope.id);
    return doc.delete();
  }
}