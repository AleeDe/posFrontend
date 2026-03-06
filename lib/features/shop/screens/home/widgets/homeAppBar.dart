import 'package:babulstore/common/widgets/appbar/appbar.dart';
import 'package:babulstore/common/widgets/product/cart/cart_menu_icon.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class THomeAppBar extends StatelessWidget {
  const THomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TTexts.homeAppBarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: TColors.darkGrey),
          ),
          Text(
            TTexts.homeAppBarSubTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.apply(color: TColors.textWhite),
          ),
        ],
      ),
      actions: [TCartCounterIcon(onPressed: () {}, iconColor: TColors.white)],
    );
  }
}
