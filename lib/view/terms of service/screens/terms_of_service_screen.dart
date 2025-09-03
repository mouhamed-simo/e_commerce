import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/privacy%20policy/widgets/info_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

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
          'Terms of Service',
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
                title: 'Welcom to Fashion Store',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
              ),
              InfoSection(
                title: 'Account to Registration',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
              ),
              InfoSection(
                title: 'Use Responsibilities',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
              ),
              InfoSection(
                title: 'Privacy Policy',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
              ),
              InfoSection(
                title: 'Intellectual Property',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
              ),
              InfoSection(
                title: 'Termination',
                content:
                    'By accessing and using this application, you accept and agree to be bound by the  terms and provision of this agrement. ',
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
