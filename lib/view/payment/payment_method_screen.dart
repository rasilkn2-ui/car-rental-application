import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_images.dart';
import 'package:car_rental_application/core/constants/app_strings.dart';
import 'package:car_rental_application/core/widgets/custom_button.dart';
import 'package:car_rental_application/model/booking_summary_model.dart';
import 'package:car_rental_application/model/payment_method_model.dart';
import 'package:car_rental_application/view/summary/summary_screen.dart';
import 'package:car_rental_application/view_model/payment_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/payment_option_card.dart';

class PaymentMethodScreen extends StatelessWidget {
  final BookingSummaryModel? booking;

  const PaymentMethodScreen({
    super.key,
    this.booking,
  });

  List<PaymentMethodModel> buildMethods(double totalAmount) => [
        PaymentMethodModel(
          title: AppStrings.securePayment,
          subtitle: "₹ ${totalAmount.toInt()}",
          iconPath: AppImages.wallet,
        ),
        PaymentMethodModel(
          title: AppStrings.paypal,
          iconPath: AppImages.paypalLogo,
        ),
        PaymentMethodModel(
          title: AppStrings.googlePay,
          iconPath: AppImages.gpayLogo,
        ),
        PaymentMethodModel(
          title: AppStrings.masterCard,
          iconPath: AppImages.mastercardLogo,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final paymentVm = context.watch<PaymentViewModel>();
    final methods = buildMethods(booking?.total ?? 0);

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 22,
                            color: AppColors.black,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          AppStrings.paymentMethods,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 34),
                    const Text(
                      AppStrings.selectPaymentMethod,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 26),
                    Expanded(
                      child: ListView.separated(
                        itemCount: methods.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 18),
                        itemBuilder: (context, index) {
                          final item = methods[index];
                          return PaymentOptionCard(
                            title: item.title,
                            subtitle: item.subtitle,
                            iconPath: item.iconPath,
                            isSelected: paymentVm.selectedIndex == index,
                            onTap: () => paymentVm.selectMethod(index),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              color: const Color(0xffF5F5F5),
              child: CustomButton(
                text: AppStrings.continueText,
                onTap: () {
                  if (paymentVm.selectedIndex < 0 ||
                      paymentVm.selectedIndex >= methods.length) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a payment method"),
                      ),
                    );
                    return;
                  }

                  final selectedMethod = methods[paymentVm.selectedIndex].title;

                  if (booking == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("$selectedMethod selected"),
                      ),
                    );
                    Navigator.pop(context);
                    return;
                  }

                  final updatedBooking = booking!.copyWith(
                    paymentMethod: selectedMethod,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SummaryScreen(
                        booking: updatedBooking,
                      ),
                    ),
                  );
                },
                height: 60,
              ),
            ),
          ],
        ),
      ),
    );
  }
}