import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/cart_controller.dart';
import 'package:tele_user/controllers/telescope_controller.dart';
import 'package:tele_user/models/telescope.dart';
import 'package:tele_user/utils/helper_functions.dart';

class ViewTelescope extends StatefulWidget {
  const ViewTelescope({super.key});

  @override
  State<ViewTelescope> createState() => _ViewTelescopeState();
}

class _ViewTelescopeState extends State<ViewTelescope> {
  final CartController _cartController = Get.put(CartController());
  final TeleController _teleController = Get.find<TeleController>();
  late Telescope telescope;
  late String id;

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
            child: GetBuilder<CartController>(builder: (_) {
              final itemInCart = _cartController.isTelescopeInCart(id);
              return ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(itemInCart ? Icons.remove_shopping_cart : Icons.shopping_cart),
                label: Text(itemInCart ? 'Remove from Cart' : 'Add to Cart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: itemInCart ? Theme.of(context).colorScheme.primary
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
              'Stock : ${telescope.stock}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}
