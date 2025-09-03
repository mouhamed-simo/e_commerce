import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/edit%20profile/views/widget/profile_from.dart';
import 'package:e_commerce/view/edit%20profile/views/widget/profile_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios),
          color: isDark ? Colors.white : Colors.black,
        ),
        title: Text(
          'Edit Profile',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24),
            ProfileImage(),
            SizedBox(height: 32),
            ProfileFrom(),
            Text(
              'Full Name',
              style: AppTextstyles.withColor(
                AppTextstyles.bodyLarge,
                isDark ? Colors.grey[300]! : Colors.grey[700]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
