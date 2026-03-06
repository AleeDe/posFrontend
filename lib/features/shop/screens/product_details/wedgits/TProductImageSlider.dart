import 'package:flutter/material.dart';
import 'package:babulstore/common/widgets/appbar/appbar.dart';
import 'package:babulstore/common/widgets/custom_shapes/curved_edges/TCurvedEdgeWidget.dart';
import 'package:babulstore/common/widgets/icons/TCircularIcon.dart';
import 'package:babulstore/common/widgets/images/t_rounded_image.dart';
import 'package:iconsax/iconsax.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/constants/colors.dart';

class TProductImageSlider extends StatelessWidget {
  const TProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return TCurvedEdgeWidget(
      child: Container(
        color: darkMode ? TColors.darkGrey : TColors.light,
        child: Stack(
          children: [
            /// Product Image Slider
            SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(TSizes.productImageRadius * 2),
                child: Center(
                  child: Image(image: AssetImage(TImages.tshirtGreenCollar)),
                ),
              ),
            ),

            /// Image slider
            Positioned(
              right: 0,
              left: TSizes.defaultSpacing,
              bottom: 30,
              child: SizedBox(
                height: 80,

                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (_, __) => TRoundedImage(
                    width: 80,
                    backgroundColor: darkMode ? TColors.dark : TColors.white,
                    border: Border.all(color: TColors.primary),
                    padding: const EdgeInsets.all(TSizes.sm),
                    imageUrl: TImages.tshirtGreenCollar,
                    applyImageRadius: true,
                  ),
                  separatorBuilder: (_, __) => const SizedBox(width: TSizes.sm),
                ),
              ),
            ),

            /// AppBar icons
            TAppBar(
              showBackArrow: true,
              actions: [TCircularIcon(icon: Iconsax.heart5, color: Colors.red)],
            ),
          ],
        ),
      ),
    );
  }
}
