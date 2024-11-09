import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:swiftpark_new/common/widget/loader/animation_loader.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class SwiftFullScreenLoader {
  ///Open Full Screen Loader dialog with a given text
  ///this method doesn't return anything
  ///
  ///Parameters:
  /// - text: The text to be displayed in the loading dialog

  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
            color: SwiftColors.primary,
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: [
                const SizedBox(
                  height: 250,
                ),
                SwiftAnimationLoaderWidget(text: text, animation: animation),
              ],
            )),
      ),
    );
  }

  ///Stop the Full Screen Loader dialog
  ///this method doesn't return anything

  static void stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
