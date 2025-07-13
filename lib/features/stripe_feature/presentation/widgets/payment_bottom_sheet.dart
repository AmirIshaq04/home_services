import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/card_validation/card_validation_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/card_validation/card_validation_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:gap/gap.dart';

class PaymentBottomSheet extends StatelessWidget {
  final VoidCallback onPayTap;
  final String totalFee;

  const PaymentBottomSheet({
    required this.onPayTap,
    required this.totalFee,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Enter Card Details",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: PrimaryColors.lightBlack),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: PrimaryColors.lightGray,
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Card Details",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: PrimaryColors.lightBlack),
                    ),
                    const Gap(15),
                    CardField(
                      onCardChanged: (card) {
                        context.read<CardValidationCubit>().onCardChanged(card);
                      },
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: PrimaryColors.lightGray),
                        border: InputBorder.none,
                        isCollapsed: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              BlocBuilder<CardValidationCubit, CardValidationCubitState>(
                  builder: (context, state) {
                final isCardValid = state is CardValid;
                return OrderStatusButton(
                    onTap: isCardValid ? onPayTap : null,
                    height: context.height * 0.051,
                    text: "Pay Now",
                    buttonColor: isCardValid
                        ? PrimaryColors.darkGreenColor
                        : PrimaryColors.disableButtonColor);
              })
            ],
          ),
        ),
      ),
    );
  }
}
