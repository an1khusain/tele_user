import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/cart_controller.dart';
import 'package:tele_user/controllers/telescope_controller.dart';
import 'package:tele_user/controllers/user_controller.dart';
import 'package:tele_user/models/telescope.dart';
import 'package:tele_user/utils/colors.dart';
import 'package:tele_user/utils/helper_functions.dart';

class ViewTelescope extends StatefulWidget {
  const ViewTelescope({super.key});

  @override
  State<ViewTelescope> createState() => _ViewTelescopeState();
}

class _ViewTelescopeState extends State<ViewTelescope> {
  final CartController _cartController = Get.put(CartController());
  final TeleController _teleController = Get.find<TeleController>();
  final UserController _userController = Get.put(UserController());
  late Telescope telescope;
  late String id;
  double avrRating = 0.0;

  @override
  void initState() {
    id = Get.arguments;
    super.initState();
  }

  @override
  void didChangeDependencies() {
    telescope = _teleController.findTelescopeById(id);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          telescope.model,
          style: TextStyle(overflow: TextOverflow.ellipsis),
        ),
      ),
      body: ListView(
        children: [
          CachedNetworkImage(
            fit: BoxFit.cover,
            height: 400,
            width: double.infinity,
            imageUrl: telescope.thumbnail.downloadUrl,
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
          SizedBox(height: 15),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: GetBuilder<CartController>(
              builder: (_) {
                final itemInCart = _cartController.isTelescopeInCart(id);
                return ElevatedButton.icon(
                  onPressed: () {
                    if (itemInCart) {
                      _cartController.removeFromCart(id);
                    } else {
                      _cartController.addToCart(telescope);
                    }
                  },
                  icon: Icon(
                    itemInCart
                        ? Icons.remove_shopping_cart
                        : Icons.shopping_cart,
                  ),
                  label: Text(itemInCart ? 'Remove from Cart' : 'Add to Cart'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: itemInCart
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onPrimary,
                    foregroundColor: Theme.of(context).colorScheme.onSecondary,
                  ),
                );
              },
            ),
          ),
          ListTile(
            title: Text(
              'Sale price : \$${priceAfterDiscount(telescope.price, telescope.discount)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              'Stock : ${telescope.stock <= 0 ? 'Stock Out' : telescope.stock}',
              style : Theme.of(context).textTheme.titleMedium,
            ),
          ),
          TextButton(
            onPressed: () async {
              buildRatingDialog();
            },
            child: Text(
              'Rate this product',
              style: TextStyle(color: Colors.blueAccent),
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> buildRatingDialog() {
    return Get.dialog(
      AlertDialog(
        title: Text('Give your feedback!'),
        content: RatingBar.builder(
          initialRating: 0.0,
          minRating: 0.0,
          allowHalfRating: true,
          direction: Axis.horizontal,
          itemCount: 5,
          itemBuilder: (ctx, index) => Icon(Icons.star, color: Colors.amber),
          onRatingUpdate: (value) {
            avrRating = value;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
              _ratingProduct();
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kShrineBrown900),
              foregroundColor: MaterialStateProperty.all(kShrineSurfaceWhite),
            ),
            child: Text('Submit'),
          ),
        ],
      ),
    );
  }

  void _ratingProduct() async {
    EasyLoading.show(status: 'Please Wait');
    final appUser = _userController.appUser.value!;
    await _teleController.addRating(telescope.id!, appUser, avrRating);
    EasyLoading.dismiss();
    Get.snackbar('Successful', 'Thanks for your rating');
  }
}
