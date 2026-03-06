import 'package:babulstore/features/authentication/controllers.onboarding/onboarding_controller.dart';
import 'package:babulstore/features/shop/screens/onboarding/widgets/onboarding_page.dart';
import 'package:babulstore/features/shop/screens/onboarding/widgets/onboardingdotnavigation.dart';
import 'package:babulstore/features/shop/screens/onboarding/widgets/onboardingnextbutton.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      backgroundColor: darkMode ? TColors.dark : TColors.white,
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: TImages.onboarding1,
                title: TTexts.onBoardingTitle1,
                subTitle: TTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: TImages.onboarding2,
                title: TTexts.onBoardingTitle2,
                subTitle: TTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: TImages.onboarding3,
                title: TTexts.onBoardingTitle3,
                subTitle: TTexts.onBoardingSubTitle3,
              ),
            ],
          ),
          const OnBoardingSkip(),

          const OnBoardingDotNavigation(),

          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
