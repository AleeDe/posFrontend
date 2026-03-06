import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:iconsax/iconsax.dart';

class TRatingAndShare extends StatelessWidget {
  const TRatingAndShare({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// rating
        Row(
          children: [
            const Icon(Iconsax.star5, color: Colors.amber, size: 24),
            const SizedBox(width: TSizes.spaceBtwItems / 2),
            Text.rich(
              TextSpan(
                text: '4.5',
                style: Theme.of(context).textTheme.bodyLarge!.apply(
                  color: darkMode ? TColors.white : TColors.black,
                  fontWeightDelta: 2,
                ),
                children: [
                  TextSpan(
                    text: ' (200 reviews)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                      color: darkMode ? TColors.white : TColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        /// share icon
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.share,
            size: TSizes.iconMd,
            color: darkMode ? TColors.white : TColors.black,
          ),
        ),
      ],
    );
  }
}
