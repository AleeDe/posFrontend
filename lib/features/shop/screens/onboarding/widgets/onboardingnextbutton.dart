import 'package:babulstore/features/authentication/controllers.onboarding/onboarding_controller.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/device/device_utility.dart';
import 'package:babulstore/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      right: TSizes.defaultSpacing,
      bottom:
          TDeviceUtils.getBottomNavigationBarheight() + TSizes.defaultSpacing,
      child: ElevatedButton(
        onPressed: controller.nextPage,
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          padding: const EdgeInsets.all(TSizes.spaceBtwItems),
          backgroundColor: dark ? Colors.white : Colors.black,
        ),
        child: const Icon(Iconsax.arrow_right_3),
      ),
    );
  }
}
