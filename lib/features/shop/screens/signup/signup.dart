import 'package:babulstore/features/shop/screens/login/widgets/logindivider.dart';
import 'package:babulstore/features/shop/screens/login/widgets/loginfooter.dart';
import 'package:babulstore/features/shop/screens/signup/widgets/signupform.dart';
import 'package:babulstore/features/shop/screens/signup/widgets/singuptitle.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: dark ? TColors.dark : TColors.white,
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              ///Title
              SingupTitle(),
              const SizedBox(height: TSizes.spaceBtwSections),

              /// Sign Up Form
              SignupForm(dark: dark),

              /// divider
              const SizedBox(height: TSizes.spaceBtwSections),
              TLoginDivider(dividerText: TTexts.orSignUpWith.capitalize!),

              // Social Media Sign Up Options
              const SizedBox(height: TSizes.spaceBtwSections),
              TLoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
