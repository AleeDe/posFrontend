import 'package:babulstore/common/widgets/images/TCircularImage.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TUserProfileTitle extends StatelessWidget {
  const TUserProfileTitle({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: TCircularImage(
        image: TImages.user1,
        width: 60,
        height: 60,
        padding: 0,
      ),
      title: Text(
        "John Doe",
        style: Theme.of(
          context,
        ).textTheme.titleMedium!.apply(color: TColors.white),
      ),
      subtitle: Text(
        "john.doe@example.com",
        style: Theme.of(
          context,
        ).textTheme.bodySmall!.apply(color: TColors.white.withOpacity(0.8)),
      ),
      trailing: IconButton(
        onPressed: onTap,
        icon: const Icon(Iconsax.edit, color: TColors.white),
      ),
    );
  }
}
