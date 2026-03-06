import 'package:babulstore/common/widgets/image_text/TVerticalImageText.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/cupertino.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: TSizes.defaultSpacing),
      child: SizedBox(
        height: 80,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: 15,
          itemBuilder: (_, index) {
            return const TVerticalImageText(
              title: "Category",
              image: TImages.clothIcon,
            );
          },
        ),
      ),
    );
  }
}
