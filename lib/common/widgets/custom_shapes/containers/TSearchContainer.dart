import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/device/device_utility.dart';
import 'package:iconsax/iconsax.dart';
import 'package:babulstore/utils/constants/sizes.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon,
    this.showBackground = true,
    this.showBoarder = true,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: TSizes.defaultSpacing,
    ),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBoarder;
  final void Function()? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: padding,
        child: Container(
          width: TDeviceUtils.getScreenWidth(context),
          padding: EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
            color: showBackground
                ? (dark ? TColors.dark : TColors.light)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
            border: showBoarder
                ? Border.all(color: dark ? TColors.light : TColors.dark)
                : null,
          ),
          child: Row(
            children: [
              Icon(
                icon ?? Iconsax.search_normal,
                color: dark ? TColors.light : TColors.dark,
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              Text(text, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
