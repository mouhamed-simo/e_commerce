import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ProfileFrom extends StatelessWidget {
  const ProfileFrom({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),

                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: const CustomTextField(
              label: 'Full Name',
              prefixIcon: Icons.person_outline,
              initialValue: 'Mohamed Mouatiqi',
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),

                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: const CustomTextField(
              label: 'Email',
              prefixIcon: Icons.email_outlined,
              initialValue: 'simomouatiki9@gmail.com',
              keyboardType: TextInputType.emailAddress,
            ),
          ),

          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),

                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: const CustomTextField(
              label: 'Phone Number',
              prefixIcon: Icons.phone_outlined,
              initialValue: '+212 605026058',
              keyboardType: TextInputType.phone,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding:const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                )
              ),
              child: Text(
                'Save Change',
                style: AppTextstyles.withColor(
                  AppTextstyles.buttonMeduim,
                  Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
