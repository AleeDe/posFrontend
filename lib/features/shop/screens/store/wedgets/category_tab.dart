import 'package:babulstore/common/widgets/brandCard/tbrandShocase.dart';
import 'package:babulstore/common/widgets/layouts/grid_layout.dart';
import 'package:babulstore/common/widgets/product/product_cards/product_card_vert.dart';
import 'package:babulstore/common/widgets/texts/TSectionHeading.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TCategoryTab extends StatelessWidget {
  const TCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              /// Brands
              TBrandShowCase(
                images: [
                  TImages.clothIcon,
                  TImages.shoeIcon,
                  TImages.electronicsIcon,
                ],
              ),

              /// Products
              TSectionHeading(
                title: 'You might like',
                onActionButtonPressed: () {},
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              TGridLayout(
                itemCount: 4,
                itemBuilder: (_, index) => TProductCardVertical(
                  brand: 'Brand ${index + 1}',
                  title: 'Product ${index + 1}',
                  price: 20.0,
                  imageUrl: TImages.acerBrand,
                  discountPercentage: 20,
                ),
              ),
              SizedBox(height: TSizes.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}
