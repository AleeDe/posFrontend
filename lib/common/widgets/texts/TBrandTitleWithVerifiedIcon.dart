import 'package:babulstore/common/widgets/texts/TBrandTitleText.dart';
import 'package:babulstore/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';
import 'package:babulstore/utils/constants/colors.dart';

class TBrandTitleWithVerifiedIcon extends StatelessWidget {
  const TBrandTitleWithVerifiedIcon({
    super.key,
    required this.brand,
    required this.maxLines,
    this.textColor,
    this.iconColor,
    this.textAlign,
    required this.brandTextSize,
  });

  final String brand;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedWidth =
            constraints.hasBoundedWidth && constraints.maxWidth.isFinite;

        final title = TBrandTitleText(
          brand: brand,
          maxLines: maxLines,
          brandTextSize: brandTextSize,
          textColor: textColor,
        );

        return Row(
          mainAxisSize: hasBoundedWidth ? MainAxisSize.max : MainAxisSize.min,
          children: [
            hasBoundedWidth ? Flexible(child: title) : title,
            const SizedBox(width: TSizes.xs),
            const Icon(
              Iconsax.verify5,
              color: TColors.primary,
              size: TSizes.iconXs,
            ),
          ],
        );
      },
    );
  }
}
