import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';

class SignupTermCond extends StatelessWidget {
  const SignupTermCond({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(value: true, onChanged: (value) {}),
        ),
        const SizedBox(width: TSizes.spaceBtwItems),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${TTexts.iAgreeTo} ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: TTexts.privacyPolicy,
                style: Theme.of(context).textTheme.bodyMedium?.apply(
                  color: dark ? TColors.white : TColors.black,
                  decoration: TextDecoration.underline,
                  decorationColor: dark ? TColors.white : TColors.black,
                ),
              ),
              TextSpan(
                text: ' and ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: "${TTexts.termsOfUse} ",
                style: Theme.of(context).textTheme.bodyMedium?.apply(
                  color: dark ? TColors.white : TColors.black,
                  decoration: TextDecoration.underline,
                  decorationColor: dark ? TColors.white : TColors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
