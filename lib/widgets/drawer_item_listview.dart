import 'package:flutter/material.dart';

import '../generated/assets.dart';
import '../models/drawer_item_model.dart';
import 'drawer_item.dart';

class DrawerItemsListView extends StatefulWidget {
  const DrawerItemsListView({super.key});

  @override
  State<DrawerItemsListView> createState() => _DrawerItemsListViewState();
}

class _DrawerItemsListViewState extends State<DrawerItemsListView> {
  int _selectedIndex = 0;

  final List<DrawerItemModel> drawerItems = [
    DrawerItemModel(text: 'Dashboard', icon: Assets.imagesCategory2),
    DrawerItemModel(text: 'Transactions', icon: Assets.imagesConvertCard),
    DrawerItemModel(text: 'Statistics', icon: Assets.imagesGraph),
    DrawerItemModel(text: 'Wallet Account', icon: Assets.imagesWallet2),
    DrawerItemModel(text: 'My Investment', icon: Assets.imagesChart2),
  ];
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: drawerItems.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              if (_selectedIndex == index) {
                _selectedIndex = -1;
              } else {
                _selectedIndex = index;
              }
            });
          },
          child: DrawerItem(
            drawerItemModel: drawerItems[index],
            isSelected: _selectedIndex == index,
          ),
        );
      },
    );
  }
}
