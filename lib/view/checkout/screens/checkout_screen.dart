import 'package:e_commerce/utlis/app_textStyles.dart';
import 'package:e_commerce/view/checkout/widgets/address_card_2.dart';
import 'package:e_commerce/view/checkout/widgets/check_out_buttom_bar.dart';
import 'package:e_commerce/view/checkout/widgets/order_summary_card.dart';
import 'package:e_commerce/view/checkout/widgets/payment_method_card.dart';
import 'package:e_commerce/view/order%20confirmation/screens/order_confirmation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'Checkout',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTile(context, 'Shipping Address'),
            const SizedBox(height: 16),
            const AddressCard2(),
            const SizedBox(height: 24),
            _buildSectionTile(context, 'Payment Method'),
            const SizedBox(height: 16),
            const PaymentMethodCard(),
            const SizedBox(height: 24),
            _buildSectionTile(context, 'Order Summary'),
            const SizedBox(height: 16),
            OrderSummaryCard(),
          ],
        ),
      ),
      bottomNavigationBar: CheckOutButtomBar(
        totalAmount: 662.33,
        onPlaceOrder: () {
          // generate a random  order number( in real app , this come from  backend)
          final orderNumber =
              'ORD${DateTime.now().millisecondsSinceEpoch.toString()}';
          Get.to(() =>  OrderConfirmationScreen(
            orderNumber: orderNumber,
            totalAmount:662.23 ,
          ));
        },
      ),
    );
  }

  Widget _buildSectionTile(BuildContext context, String title) {
    return Text(
      title,
      style: AppTextstyles.withColor(
        AppTextstyles.h3,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
