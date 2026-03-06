import 'package:babulstore/features/shop/screens/product_details/wedgits/TProductImageSlider.dart';
import 'package:babulstore/features/shop/screens/product_details/wedgits/RatingAndSharing.dart';
import 'package:babulstore/features/shop/screens/product_details/wedgits/product_attributes.dart';
import 'package:babulstore/features/shop/screens/product_details/wedgits/product_meta_data.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/colors.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: darkMode ? TColors.dark : TColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 1 Product Image Slider
            TProductImageSlider(),

            /// 2 Product Details
            Padding(
              padding: EdgeInsets.only(
                right: TSizes.defaultSpacing,
                left: TSizes.defaultSpacing,
                bottom: TSizes.defaultSpacing,
              ),
              child: Column(
                children: [
                  /// rating and share icons
                  TRatingAndShare(),

                  /// price, title, stock, brand
                  TProductMetaData(),

                  /// attributes
                  TPRoductAttributes(),

                  /// checkout button
                  /// Description
                  /// Reviews
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
