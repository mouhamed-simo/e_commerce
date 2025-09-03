import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/privacy%20policy/widgets/info_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
//4:54:54

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenSized = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'Privacy Policy',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(screenSized.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoSection(
                title: 'Information We Collect',
                content:
                    'We collet infromation  that you provide directly to us , including name,email address, and shipping information. ',
              ),
              InfoSection(
                title: 'How we use Your Information',
                content:
                    'we  use the information we collect to provide , maintain , and improve our services,   proccess your  transactions , and sen you updates.',
              ),
              InfoSection(
                title: 'Information Sharing',
                content:
                    'we  use the information we collect to provide , maintain , and improve our services,   proccess your  transactions , and sen you updates.',
              ),
              InfoSection(
                title: 'Data Security',
                content:
                    'We collet infromation  that you provide directly to us , including name,email address, and shipping information. ',
              ),
              InfoSection(
                title: 'Your Rights',
                content:
                    'We collet infromation  that you provide directly to us , including name,email address, and shipping information. ',
              ),
              InfoSection(
                title: 'Cookie Policy ',
                content:
                    'We collet infromation  that you provide directly to us , including name,email address, and shipping information. ',
              ),

              const SizedBox(height: 24),
              Text(
                'Last updated : March 2024 ',
                style: AppTextstyles.withColor(
                  AppTextstyles.bodyLarge,
                  isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
