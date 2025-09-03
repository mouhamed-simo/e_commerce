import 'package:e_commerce/controller/navigation_controller.dart';
import 'package:e_commerce/controller/theme_controller.dart';
import 'package:e_commerce/view/account_screen.dart';
import 'package:e_commerce/view/home_screen.dart';
import 'package:e_commerce/view/shopping_screen.dart';
import 'package:e_commerce/view/widgets/custom_bottom_nav_bar.dart';
import 'package:e_commerce/view/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.put(
      NavigationController(),
    );
    return GetBuilder<ThemeController>(
      builder: (ThemeController) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: AnimatedSwitcher(
          duration: Duration(milliseconds: 200),
          child: Obx(
            () => IndexedStack(
              key: ValueKey(navigationController.currentIndex.value),
              index: navigationController.currentIndex.value,
              children: [
                HomeScreen(),
                ShoppingScreen(),
                WishlistScreen(),
                AccountScreen(),
              ],
            ),
          ),
        ),
        bottomNavigationBar:const  CustomBottomNavBar(),
      ),
    );
  }
}
