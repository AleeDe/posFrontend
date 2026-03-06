import 'package:babulstore/common/widgets/appbar/appbar.dart';
import 'package:babulstore/common/widgets/icons/TCircularIcon.dart';
import 'package:babulstore/common/widgets/layouts/grid_layout.dart';
import 'package:babulstore/common/widgets/product/product_cards/product_card_vert.dart';
import 'package:babulstore/features/shop/screens/home/home.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkmode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: darkmode ? TColors.dark : TColors.white,
      appBar: TAppBar(
        title: Text(
          "Wishlist",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          TCircularIcon(
            icon: Iconsax.add,
            onPressed: () => Get.to(const HomeScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              TGridLayout(
                itemCount: 4,
                itemBuilder: (_, context) => const TProductCardVertical(
                  imageUrl: TImages.clothIcon,
                  title: "Casual T-Shirt",
                  brand: "Brand Name",
                  price: 25.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
