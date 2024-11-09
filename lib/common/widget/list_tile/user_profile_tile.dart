import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/custom_widget/circular_image.dart';
import 'package:swiftpark_new/features/authentication/screen/home/widget/shimmer_effect.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';


import '../../../utils/constants/colors.dart';

class SwiftUserProfileTile extends StatelessWidget {
  const SwiftUserProfileTile({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return ListTile(
      leading: Obx(() {
        final networkImage = controller.user.value.profilePicture;
        final image = networkImage.isNotEmpty ? networkImage : SwiftImages.user;
        return controller.imageUploading.value
            ? const SwiftShimmerEffect(height: 80, width: 80, radius: 80)
            : SwiftCircularImage(
                image: image,
                width: 80,
                height: 80,
                isNetworkImage: networkImage.isNotEmpty,
              );
      }),
      title: Text(
        controller.user.value.fullName,
        style: Theme.of(context)
            .textTheme
            .headlineSmall!
            .apply(color: SwiftColors.white),
      ),
      subtitle: Text(
        controller.user.value.email,
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .apply(color: SwiftColors.white),
      ),
      trailing: IconButton(
        icon: const Icon(
          Icons.edit,
          color: SwiftColors.white,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
