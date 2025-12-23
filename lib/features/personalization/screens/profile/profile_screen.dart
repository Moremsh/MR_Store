import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/shimmer/shimmer.dart';
import 'package:ecommerce_app/common/widgets/images/circular_image.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_app/features/personalization/screens/profile/widgets/change_name.dart';
import 'package:ecommerce_app/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
      appBar: KAppBar(title: Text("Profile"), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              // Profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Obx(() {
                      final networkImage = controller.user.value.profilePicture;
                      final image = networkImage.isNotEmpty
                          ? networkImage
                          : KImageStrings.user;
                      return controller.imageUploading.value ?
                        const KShimmerEffect(width: 80, height: 80, radius: 80,)  :
                        KCircularImage(image: KImageStrings.user, width: 80, height: 80,isNetworkImage: networkImage.isEmpty,);
                    }),
                    TextButton(
                      onPressed: () {},
                      child: Text("Change Profile Picture"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: KSizes.spaceBtwItems / 3),

              // Details
              Divider(),
              const SizedBox(height: KSizes.spaceBtwItems),
              const KTextHeader(
                title: "Profile Information",
                padding: EdgeInsetsGeometry.zero,
              ),
              const SizedBox(height: KSizes.spaceBtwItems),

              // Profile Settings
              KProfileMenu(
                onPressed: () => Get.to(() => ChangeNameScreen()),
                title: 'Name',
                value:
                    '${controller.user.value.firstName} ${controller.user.value.lastName}',
                icon: Icons.keyboard_arrow_right_outlined,
              ),
              KProfileMenu(
                onPressed: () {},
                title: 'User Name',
                value: controller.user.value.username,
                icon: Icons.keyboard_arrow_right_outlined,
              ),

              // Personal Settings
              Divider(),
              const SizedBox(height: KSizes.spaceBtwItems),
              const KTextHeader(
                title: "Personal Information",
                padding: EdgeInsetsGeometry.zero,
              ),
              const SizedBox(height: KSizes.spaceBtwItems),

              KProfileMenu(
                onPressed: () {},
                title: 'User ID',
                value: controller.user.value.id,
                icon: Iconsax.copy_copy,
              ),
              KProfileMenu(
                onPressed: () {},
                title: 'Email',
                value: controller.user.value.email,
                icon: Icons.keyboard_arrow_right_outlined,
              ),
              KProfileMenu(
                onPressed: () {},
                title: 'Phone Number',
                value: controller.user.value.phoneNumber,
                icon: Icons.keyboard_arrow_right_outlined,
              ),
              KProfileMenu(
                onPressed: () {},
                title: 'Gender',
                value: 'Male',
                icon: Icons.keyboard_arrow_right_outlined,
              ),
              KProfileMenu(
                onPressed: () {},
                title: 'Date Of Birth',
                value: '23 may, 2000',
                icon: Icons.keyboard_arrow_right_outlined,
              ),

              Divider(),
              const SizedBox(height: KSizes.spaceBtwSections),

              // Close Account Btn
              Center(
                child: TextButton(
                  onPressed: () => controller.deleteAccountWarningPopup(),
                  child: const Text(
                    "Close Account",
                    style: TextStyle(color: Colors.red),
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
