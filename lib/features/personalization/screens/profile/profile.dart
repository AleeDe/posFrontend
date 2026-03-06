import 'package:babulstore/common/widgets/appbar/appbar.dart';
import 'package:babulstore/common/widgets/images/TCircularImage.dart';
import 'package:babulstore/common/widgets/texts/TSectionHeading.dart';
import 'package:babulstore/features/personalization/screens/profile/wedgits/profile_menu.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/image_strings.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkmode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: darkmode ? TColors.dark : Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: Text(
          "Profile",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),

          /// Profile Picture and Edit Button
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    TCircularImage(image: TImages.user1, width: 80, height: 80),
                    TextButton(onPressed: () {}, child: Text("Edit Profile")),
                  ],
                ),
              ),

              /// Profile Details
              const SizedBox(height: TSizes.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),
              const TSectionHeading(
                title: "Profile Information",
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              ProfileMenu(title: "Name", value: "John Doe", onTap: () {}),
              ProfileMenu(
                title: 'User ID',
                value: '45689',
                onTap: () {},
                icon: Iconsax.copy,
              ),
              ProfileMenu(
                title: 'E-mail',
                value: 'coding_with_t',
                onTap: () {},
              ),
              ProfileMenu(
                title: 'Phone Number',
                value: '+92-317-8059528',
                onTap: () {},
              ),
              ProfileMenu(title: 'Gender', value: 'Male', onTap: () {}),
              ProfileMenu(
                title: 'Date of Birth',
                value: '10 Oct, 1994',
                onTap: () {},
              ),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Close Account",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.apply(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
