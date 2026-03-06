import 'package:babulstore/common/widgets/custom_shapes/containers/roundedContainer.dart';
import 'package:babulstore/common/widgets/images/TCircularImage.dart';
import 'package:babulstore/common/widgets/texts/TBrandTitleWithVerifiedIcon.dart';
import 'package:babulstore/common/widgets/texts/product_price_text.dart';
import 'package:babulstore/common/widgets/texts/product_title_text.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/enums.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class TProductMetaData extends StatelessWidget {
  const TProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = THelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// price & sale price
        Row(
          children: <Widget>[
            // Sale Tag
            TRoundedContainer(
              radius: TSizes.sm,
              backgroundColor: TColors.secondary.withValues(alpha: 0.8),
              padding: EdgeInsets.symmetric(
                horizontal: TSizes.sm,
                vertical: TSizes.xs,
              ),
              child: Text(
                '25%',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.apply(color: TColors.black),
              ),
            ),
            const SizedBox(width: TSizes.spaceBtwItems),

            /// price
            Text(
              '\$ 150',
              style: Theme.of(context).textTheme.titleSmall!.apply(
                color: darkMode ? TColors.white : TColors.black,
                decoration: TextDecoration.lineThrough,
                fontWeightDelta: 2,
              ),
            ),
            const SizedBox(width: TSizes.spaceBtwItems),
            const TProductPriceText(price: 175, isLarge: true),
          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        /// Title
        TProductTitleText(title: 'Green T-Shirt'),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        /// stock update
        Row(
          children: [
            TProductTitleText(title: 'Status'),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text(
              'In Stock',
              style: Theme.of(context).textTheme.titleMedium!.apply(
                color: darkMode ? TColors.white : TColors.black,
                fontWeightDelta: 1,
              ),
            ),
          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        /// brand
        Row(
          children: [
            TCircularImage(
              image: TImages.shoeIcon,
              width: 32,
              height: 32,
              overlayColor: darkMode ? TColors.white : TColors.black,
            ),
            const TBrandTitleWithVerifiedIcon(
              brand: 'Zara',
              maxLines: 1,
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
