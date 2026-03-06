import 'package:babulstore/common/widgets/custom_shapes/containers/roundedContainer.dart';
import 'package:babulstore/common/widgets/texts/TSectionHeading.dart';
import 'package:babulstore/common/widgets/texts/product_price_text.dart';
import 'package:babulstore/common/widgets/texts/product_title_text.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TPRoductAttributes extends StatelessWidget {
  const TPRoductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        /// selectable attributes price & desc
        TRoundedContainer(
          padding: EdgeInsets.all(TSizes.sm),
          backgroundColor: darkMode ? TColors.darkerGrey : TColors.grey,
          child: Column(
            children: [
              /// Title, price and stock
              Row(
                children: [
                  TSectionHeading(title: 'variation', showActionButton: false),
                  SizedBox(width: TSizes.spaceBtwItems),

                  /// actual price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TProductTitleText(title: 'Price : ', smallSize: true),

                          /// actual price
                          Text(
                            '\$25',
                            style: Theme.of(context).textTheme.labelLarge!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          SizedBox(width: TSizes.spaceBtwItems),

                          /// sale price
                          TProductPriceText(price: 20),
                        ],
                      ),

                      /// stock
                      Row(
                        children: [
                          TProductTitleText(title: 'Stock : ', smallSize: true),

                          /// actual price
                          Text(
                            'In Stock',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              /// variation Description
              TProductTitleText(
                title:
                    'This is the description of the variation. It can be a long description that describes the variation in detail.',
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwItems),

        /// Attributes
        Column(
          children: [
            TSectionHeading(title: 'Color', showActionButton: false),
            SizedBox(height: TSizes.spaceBtwItems / 2),
            ChoiceChip(
              label: Text('Green'),
              selected: true,
              onSelected: (value) {},
            ),
          ],
        ),
      ],
    );
  }
}
