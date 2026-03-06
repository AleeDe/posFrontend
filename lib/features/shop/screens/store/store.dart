import 'package:babulstore/common/widgets/appbar/TTabBar.dart';
import 'package:babulstore/common/widgets/appbar/appbar.dart';
import 'package:babulstore/common/widgets/brandCard/tBrandCard.dart';
import 'package:babulstore/common/widgets/custom_shapes/containers/TSearchContainer.dart';
import 'package:babulstore/common/widgets/layouts/grid_layout.dart';
import 'package:babulstore/common/widgets/product/cart/cart_menu_icon.dart';
import 'package:babulstore/common/widgets/texts/TSectionHeading.dart';
import 'package:babulstore/features/shop/screens/store/wedgets/category_tab.dart';
import 'package:babulstore/utils/constants/colors.dart';
import 'package:babulstore/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final tabs = ['All', 'Electronics', 'Shoes', 'Cosmetics', 'Sports'];
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: darkMode ? TColors.dark : TColors.white,
        appBar: TAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [TCartCounterIcon(onPressed: () {})],
        ),

        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: darkMode ? TColors.dark : TColors.white,
                expandedHeight: 440,

                flexibleSpace: Padding(
                  padding: EdgeInsetsGeometry.all(TSizes.defaultSpacing),
                  child: ListView(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      /// search Bar
                      SizedBox(height: TSizes.spaceBtwItems),
                      TSearchContainer(
                        text: 'Search for products',
                        showBoarder: true,
                        showBackground: false,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(height: TSizes.spaceBtwSections),

                      /// Featured Brand
                      TSectionHeading(
                        title: 'Featured Brands',
                        showActionButton: true,
                        onActionButtonPressed: () {},
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems / 1.5),

                      TGridLayout(
                        itemCount: 4,
                        maxAxisExtent: 80,
                        itemBuilder: (_, index) {
                          return TBrandCard(showBorder: true, onTap: () {});
                        },
                      ),
                    ],
                  ),
                ),

                // tabs
                bottom: TTabBar(tabs: tabs),
              ),
            ];
          },
          body: TabBarView(
            children: [
              TCategoryTab(),
              TCategoryTab(),
              TCategoryTab(),
              TCategoryTab(),
              TCategoryTab(),
            ],
          ),
        ),
      ),
    );
  }
}
