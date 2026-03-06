import 'package:babulstore/common/widgets/brandCard/tBrandCard.dart';
import 'package:babulstore/common/widgets/custom_shapes/containers/roundedContainer.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TBrandShowCase extends StatelessWidget {
  const TBrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return TRoundedContainer(
      showBorder: true,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(TSizes.md),
      borderColor: TColors.darkGrey,
      margin: EdgeInsets.only(bottom: TSizes.spaceBtwItems),
      child: Column(
        children: [
          /// brand with product count
          const TBrandCard(showBorder: false),
          const SizedBox(height: TSizes.spaceBtwItems),

          ///Brand top 3 products images
          Row(
            children: images
                .map((image) => _buildBrandShowCaseItem(image, darkMode))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandShowCaseItem(String image, bool darkMode) {
    return Expanded(
      child: TRoundedContainer(
        height: 100,
        backgroundColor: darkMode ? TColors.darkGrey : TColors.light,
        margin: EdgeInsets.only(right: TSizes.sm),
        padding: EdgeInsets.all(TSizes.md),
        child: Image(fit: BoxFit.contain, image: AssetImage(image)),
      ),
    );
  }
}
