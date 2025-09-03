import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/help%20center/widgets/question_card.dart';
import 'package:flutter/material.dart';

class PopularQuestionsSection extends StatelessWidget {
  const PopularQuestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular Qwestions',
            style: AppTextstyles.withColor(
              AppTextstyles.h3,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),
          const SizedBox(height: 16),
        const   QuestionCard( title: 'How to track my order?', icon: Icons.local_shipping_outlined,),
        const SizedBox(height: 16),
        const   QuestionCard( title: 'How to return an item?', icon: Icons.local_shipping_outlined,),
        ],
      ),
    );
  }
}
