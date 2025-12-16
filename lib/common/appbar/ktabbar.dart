import 'package:ecommerce_app/utils/devices/device_utils.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../utils/consts/colors.dart';

class KTabBar extends StatelessWidget implements PreferredSizeWidget {
  const KTabBar({super.key, required this.tabs});

  final List<Widget> tabs ;
  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? KColors.black : KColors.white,
      child: TabBar(
        isScrollable: true,
        indicatorColor: KColors.primaryColor,
        unselectedLabelColor: KColors.darkGrey,
        labelColor: dark ? KColors.white : KColors.primaryColor,
        tabs: tabs,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kDeviceUtils.getAppBarHeight());
}
