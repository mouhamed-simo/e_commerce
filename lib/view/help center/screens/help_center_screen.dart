import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/help%20center/widgets/contact_supprot_section.dart';
import 'package:e_commerce/view/help%20center/widgets/help_categories_section.dart';
import 'package:e_commerce/view/help%20center/widgets/popular_questions_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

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
          'Help Center',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(context, isDark)
            ,
            const SizedBox(height: 24,),
            PopularQuestionsSection(),
            const SizedBox(height: 24,),
            const HelpCategoriesSection(),
             const SizedBox(height: 24,),
            const ContactSupprotSection(),
            ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.1)
                : Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for help',
          hintStyle: AppTextstyles.withColor(
            AppTextstyles.bodyMeduim,
            isDark ? Colors.grey[300]! : Colors.grey[600]!,
          ),
          prefixIcon: Icon(
            Icons.search_outlined,
            color: isDark ? Colors.grey[300]! : Colors.grey[600]!,
          ),
           border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
           ),
           filled: true,
           fillColor: Theme.of(context).cardColor,
        ),
      ),
    );
  }
}
