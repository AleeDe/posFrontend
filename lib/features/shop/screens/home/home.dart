import 'package:babulstore/common/widgets/custom_shapes/containers/TSearchContainer.dart';
import 'package:babulstore/common/widgets/custom_shapes/containers/primaryHeaderContainer.dart';
import 'package:babulstore/common/widgets/layouts/grid_layout.dart';
import 'package:babulstore/common/widgets/product/product_cards/product_card_vert.dart';
import 'package:babulstore/common/widgets/texts/product_title_text.dart';
import 'package:babulstore/features/shop/screens/home/widgets/TPromoSlider.dart';
import 'package:babulstore/features/shop/screens/home/widgets/homeAppBar.dart';
import 'package:babulstore/features/shop/screens/home/widgets/homeCategories.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Keep data out of the widget tree
  static final List<Map<String, dynamic>> demoProducts = [
    {
      'imageUrl': TImages.nikeShoes,
      'title': 'Nike Air Shoes',
      'brand': 'Nike',
      'price': 12.99,
      'discountPercentage': 25.0,
    },
    {
      'imageUrl': TImages.nikeWildhorse,
      'title': 'Adidas Running Shoes',
      'brand': 'Adidas',
      'price': 15.99,
      'discountPercentage': 30.0,
    },
    {
      'imageUrl': TImages.leatherJacket3,
      'title': 'Puma Sports Shoes',
      'brand': 'Puma',
      'price': 10.99,
      'discountPercentage': 20.0,
    },
    {
      'imageUrl': TImages.tshirtRedCollar,
      'title': 'Reebok Classic Shoes',
      'brand': 'Reebok',
      'price': 14.99,
      'discountPercentage': 15.0,
    },
    {
      'imageUrl': TImages.samsungS9MobileBack,
      'title': 'Under Armour Training Shoes',
      'brand': 'Under Armour',
      'price': 18.99,
      'discountPercentage': 10.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: darkMode ? TColors.dark : TColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            TPrimaryHeaderContainer(
              child: Column(
                children: const [
                  /// AppBar
                  THomeAppBar(),
                  SizedBox(height: TSizes.spaceBtwSections),

                  /// Search Bar
                  TSearchContainer(text: "Search for products"),
                  SizedBox(height: TSizes.spaceBtwSections),

                  /// Categories
                  THomeCategories(),
                  SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            ),

            /// Body
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpacing),
              child: Column(
                children: [
                  /// Promo Slider
                  const TPromoSlider(
                    banners: [
                      TImages.promoBanner1,
                      TImages.promoBanner2,
                      TImages.promoBanner3,
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),

                  /// Popular Products Title and See All Button
                  Row(
                    children: [
                      const TProductTitleText(
                        title: 'Popular Products',
                        isLarge: true,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'View All',
                          style: TextStyle(color: TColors.grey),
                        ),
                      ),
                    ],
                  ),

                  /// Popular Products Grid
                  TGridLayout(
                    itemCount: demoProducts.length,
                    itemBuilder: (context, index) {
                      final product = demoProducts[index];

                      return TProductCardVertical(
                        imageUrl: product['imageUrl'] as String,
                        title: product['title'] as String,
                        brand: product['brand'] as String,
                        price: (product['price'] as num).toDouble(),
                        // If your card supports discount, pass it too:
                        discountPercentage:
                            (product['discountPercentage'] as num).toDouble(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
