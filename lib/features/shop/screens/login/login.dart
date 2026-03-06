import 'package:babulstore/common/styles/spacing_styles.dart';
import 'package:babulstore/features/shop/screens/login/widgets/logindivider.dart';
import 'package:babulstore/features/shop/screens/login/widgets/loginfooter.dart';
import 'package:babulstore/features/shop/screens/login/widgets/loginform.dart';
import 'package:babulstore/features/shop/screens/login/widgets/loginheader.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: darkMode ? TColors.dark : TColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              /// Logo, Title & SubTitle
              TLoginHeader(),

              /// Form
              TLoginForm(),

              /// Divider
              TLoginDivider(dividerText: TTexts.orSignInWith.capitalize!),
              const SizedBox(height: TSizes.spaceBtwSections),
              // Footer
              TLoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
