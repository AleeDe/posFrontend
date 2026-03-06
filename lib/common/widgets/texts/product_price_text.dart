import 'package:babulstore/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class TProductPriceText extends StatelessWidget {
  const TProductPriceText({
    super.key,
    required this.price,
    this.isLarge = false,
    this.lineThrough = false,
    this.maxLines = 1,
  });
  final double price;
  final currencySign = '\$';
  final bool isLarge;
  final bool lineThrough;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      '\$${price.toStringAsFixed(2)}',
      style: isLarge
          ? Theme.of(context).textTheme.titleLarge!.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
              color: dark ? TColors.light : TColors.dark,
              fontWeightDelta: 5,
            )
          : Theme.of(context).textTheme.labelMedium!.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
              color: dark ? TColors.light : TColors.dark,
              fontWeightDelta: 5,
            ),
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
    );
  }
}
