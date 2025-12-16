import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/devices/device_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class KAppBar extends StatelessWidget implements PreferredSizeWidget {
  const KAppBar({super.key, this.actions, this.title, this.showBackArrow = false, this.leadingIcon, this.onPressedLeading});
  final List<Widget>? actions ;
  final Widget? title ;
  final bool showBackArrow ;
  final IconData? leadingIcon;
  final VoidCallback? onPressedLeading ;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: KSizes.md),
      child: AppBar(
        automaticallyImplyLeading: false,
        actions: actions,
        title: title,
        leading: showBackArrow ?
        IconButton(onPressed: () => Get.back(), icon: Icon(Icons.arrow_back)) : leadingIcon != null ? IconButton(onPressed: onPressedLeading, icon: Icon(leadingIcon)) : null,

      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kDeviceUtils.getAppBarHeight());
}
