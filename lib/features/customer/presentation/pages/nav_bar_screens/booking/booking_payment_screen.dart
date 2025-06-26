import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/payment_method_widget.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/widgets/payment_bottom_sheet.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingPaymentScreen extends StatelessWidget {
  const BookingPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Payment Methods",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Column(
        children: [
          PaymentMethodWidget(
            serviceFee: "\$200",
            bookingFee: "\$2",
            totalFee: "\$200",
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) {
                  return PaymentBottomSheet(
                    totalFee: "202",
                    onPayTap: () {
                      Navigator.pop(context);
                      context
                          .read<CreatePaymentIntentCubit>()
                          .startStripePayment(
                            amount: "202.00", // amount in cents, for $202.00
                            userId:
                                "685906031d26d5bd7157c346", // replace with actual userId
                            providerId:
                                "685906991d26d5bd7157c34f", // replace with actual providerId
                          );
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
