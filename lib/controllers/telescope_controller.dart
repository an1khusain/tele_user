import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:tele_user/models/app_user.dart';
import 'package:tele_user/models/rating_model.dart';
import '../DB/db_helper.dart';
import '../models/brand.dart';
import '../models/image_model.dart';
import '../models/telescope.dart';
import '../utils/constants.dart';

class TeleController extends GetxController {
  List<Brand> brandList = [];
  List<Telescope> telescopeList = [];

  @override
  void onInit() {
    getAllBrand();
    getAllTelescope();

    super.onInit();
  }

  Telescope findTelescopeById(String id) =>
      telescopeList.firstWhere((e) => e.id == id);

  Future<void> updateTelescopeField(
    String id,
    String field,
    dynamic value,
  ) async {
    return DbHelper.updateTelescopeField(id, {field: value});
  }

  Future<void> addTelescope(Telescope telescope) async {
    return await DbHelper.addTelescope(telescope);
  }

  Future<void> addBrand(String name) async {
    final brand = Brand(name: name);
    return DbHelper.addBrand(brand);
  }

  Future<void> addRating(String id, AppUser appUser, num rating) async {
    final ratingModel = RatingModel(appUser: appUser, rating: rating);
    await DbHelper.addRating(id, ratingModel);
    final snapShot = await DbHelper.getAllRating(id);
    final List<RatingModel> ratingList = List.generate(
      snapShot.docs.length,
      (index) => RatingModel.fromJson(snapShot.docs[index].data()),
    );
    num total = 0;
    for (final rating in ratingList) {
      total += rating.rating;
    }
    final avgRating = total / ratingList.length;
    return DbHelper.updateTelescopeField(id, {'avrRating': avgRating});
  }

  Future<void> deleteImage(String id, ImageModel image) async {
    final photoRef = FirebaseStorage.instance.ref().child(
      '$telescopeDirectory${image.imageName}',
    );
    return await photoRef.delete();
  }

  Future<void> deleteTelescope(Telescope telescope) async {
    return await DbHelper.deleteTelescope(telescope);
  }

  getAllBrand() {
    DbHelper.getAllBrands().listen((snapshot) {
      brandList = List.generate(
        snapshot.docs.length,
        (index) => Brand.fromJson(snapshot.docs[index].data()),
      );
      update();
    });
  }

  getAllTelescope() {
    DbHelper.getAllTelescopes().listen((snapshot) {
      telescopeList = List.generate(
        snapshot.docs.length,
        (index) => Telescope.fromJson(snapshot.docs[index].data()),
      );
      update();
    });
  }

  Future<ImageModel> uploadImage(String imagePath) async {
    final String imageName = 'image${DateTime.now().millisecondsSinceEpoch}';

    final photoRef = FirebaseStorage.instance.ref().child(
      '$telescopeDirectory$imageName',
    );
    final uploadTask = photoRef.putFile(File(imagePath));
    final snapshot = await uploadTask.whenComplete(() => null);
    final url = await snapshot.ref.getDownloadURL();
    return ImageModel(
      imageName: imageName,
      imageDescription: telescopeDirectory,
      downloadUrl: url,
    );
  }
}
