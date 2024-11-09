import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/utils/device/device_utility.dart';


class SwiftAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SwiftAppBar({
    super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.actions,
    this.leadingOnPressed,
    this.centerTitle,
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBackArrow
          ? IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
            )
          : leadingIcon != null
              ? IconButton(
                  onPressed: leadingOnPressed,
                  icon: Icon(leadingIcon),
                )
              : null,
      title: title,
      centerTitle: centerTitle,
      actions: actions,
      // toolbarHeight: SwiftDeviceUtils.getAppBarHeight(), //
      toolbarHeight:
          SwiftDeviceUtils.getAppBarHeight(), // Default AppBar height
    );
  }

  @override
  @override
  Size get preferredSize => Size.fromHeight(
        SwiftDeviceUtils.getAppBarHeight(),
      );
}
