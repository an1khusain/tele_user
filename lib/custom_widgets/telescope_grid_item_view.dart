import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tele_user/models/telescope.dart';
import 'package:tele_user/utils/constants.dart';
import 'package:tele_user/utils/helper_functions.dart';

class TelescopeGridItemView extends StatelessWidget {
  final Telescope telescope;

  const TelescopeGridItemView({super.key, required this.telescope});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed('/view-tele', arguments: telescope.id);
      },
      child: Card(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    fit: BoxFit.cover,
                    imageUrl: telescope.thumbnail.downloadUrl,
                    placeholder: (ctx, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (ctx, url, error) => const Icon(Icons.error),
                  ),
                ),
                Text(
                  telescope.model,
                  style: TextStyle(
                    fontSize: 20,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (telescope.discount > 0)
                  Padding(
                    padding: EdgeInsetsDirectional.all(6.0),
                    child: RichText(
                      text: TextSpan(
                        text:
                            '$currencySymbol${priceAfterDiscount(telescope.price, telescope.discount)}',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                        children: [
                          TextSpan(
                            text: '$currencySymbol${telescope.price}',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough
                            )
                          )
                        ]
                      ),
                    ),
                  ),
                if (telescope.discount == 0)
                  Padding(padding: EdgeInsets.all(6.0), child: Text('$currencySymbol${telescope.price}', style: TextStyle(fontSize: 30))),
                Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1), child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(telescope.avrRating.toStringAsFixed(1)),
                    SizedBox(width: 5),
                    RatingBar.builder(
                      initialRating: telescope.avrRating.toDouble(),
                        minRating: 0.0,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        ignoreGestures: true,
                        itemSize: 20,
                        itemCount: 5,
                        itemPadding: EdgeInsets.symmetric(horizontal: 2),
                        itemBuilder: (context, index) => Icon(Icons.star, color: Colors.amber,),
                        onRatingUpdate: (rating) {})
                  ],
                ),),
              ],
            ),
            if (telescope.discount > 0)
              Positioned(
                  left: 0,
                  right: 0,
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(2),
                    child: Text('${telescope.discount}% OFF', style: TextStyle(fontSize: 15, color: Colors.white),),
                  ))
          ],
        ),
      ),
    );
  }
}
