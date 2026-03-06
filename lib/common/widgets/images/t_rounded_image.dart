import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';

class TRoundedImage extends StatelessWidget {
  const TRoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.border,
    this.backgroundColor = TColors.light,
    this.fit = BoxFit.contain,
    this.padding = EdgeInsets.zero,
    this.isNetworkImage = false,
    this.onTap,
    this.applyImageRadius = true,
    this.imageRadius = TSizes.md,
  });

  final double? width, height;
  final String imageUrl;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onTap;
  final double imageRadius;
  final bool applyImageRadius;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          borderRadius: applyImageRadius
              ? BorderRadius.circular(imageRadius)
              : BorderRadius.zero,
          color: dark ? TColors.dark : backgroundColor,
        ),
        child: Image(
          image: isNetworkImage
              ? NetworkImage(imageUrl)
              : AssetImage(imageUrl) as ImageProvider,
          fit: fit,
        ),
      ),
    );
  }
}
