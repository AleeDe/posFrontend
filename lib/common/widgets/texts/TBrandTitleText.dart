import 'package:babulstore/utils/constants/enums.dart';
import 'package:flutter/material.dart';

class TBrandTitleText extends StatelessWidget {
  const TBrandTitleText({
    super.key,
    required this.brand,
    required this.maxLines,
    required this.brandTextSize,
    required this.textColor,
  });

  final String brand;
  final int maxLines;
  final TextSizes brandTextSize;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Text(
      brand,
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
      style: brandTextSize == TextSizes.small
          ? Theme.of(context).textTheme.labelMedium!.apply(color: textColor)
          : brandTextSize == TextSizes.medium
          ? Theme.of(context).textTheme.labelLarge!.apply(color: textColor)
          : brandTextSize == TextSizes.large
          ? Theme.of(context).textTheme.bodyMedium!.apply(color: textColor)
          : Theme.of(context).textTheme.labelMedium!.apply(color: textColor),
    );
  }
}
