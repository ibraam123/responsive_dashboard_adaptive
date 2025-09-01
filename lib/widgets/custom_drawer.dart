import 'package:flutter/material.dart';
import 'package:responsive_dashboard_adaptive/models/drawer_item_model.dart';
import 'package:responsive_dashboard_adaptive/widgets/user_info_list_tile.dart';

import '../generated/assets.dart';
import 'drawer_item.dart';
import 'drawer_item_listview.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});


  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4.0, // Add elevation for a more defined drawer
      child: Container(
        color: Colors.white,
        child: CustomScrollView( // Use CustomScrollView for better performance with long lists
          slivers: [
            SliverToBoxAdapter(
              child: UserInfoListTile(
                icon: Assets.imagesFrame,
                title: 'Ibraam Magdy',
                subtitle: "ibraam@gmail.com",
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            const DrawerItemsListView(),
            SliverFillRemaining( // Use SliverFillRemaining to push items to the bottom
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  DrawerItem(drawerItemModel: DrawerItemModel(text: "Setting", icon: Assets.imagesSetting2), isSelected: false),
                  DrawerItem(drawerItemModel: DrawerItemModel(text: "Logout", icon: Assets.imagesLogout), isSelected: false),
                  const SizedBox(height: 48,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}