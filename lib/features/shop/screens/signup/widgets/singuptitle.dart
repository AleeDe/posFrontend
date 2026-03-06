import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class SingupTitle extends StatelessWidget {
  const SingupTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      TTexts.signupTitle,
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
