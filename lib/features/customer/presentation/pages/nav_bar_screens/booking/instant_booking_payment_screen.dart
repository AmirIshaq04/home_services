// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/features/customer/presentation/widgets/payment_method_widget.dart';
// import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
// import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_state.dart';
// import 'package:beatask_flutter/features/stripe_feature/presentation/widgets/payment_bottom_sheet.dart';
// import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
// import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class InstantBookingPaymentScreen extends StatelessWidget {
//   const InstantBookingPaymentScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<CreatePaymentIntentCubit, CreatePaymentIntentState>(
//       listener: (context, state) {
//         if (state is CreatePaymentIntentFailure) {
//           SnackBarHelper.show(context, "Payment failed, please try again",
//               backgroundColor: PrimaryColors.lightGray);
//         } else if (state is CreatePaymentIntentSuccess) {
//           SnackBarHelper.show(context, "Your Booking has been confirmed!",
//               backgroundColor: PrimaryColors.lightGray);
//         }
//       },
//       child: Scaffold(
//         backgroundColor: PrimaryColors.grayScaffoldColor,
//         appBar: CustomAppBar(
//           leadingIcon: Icons.chevron_left,
//           onTap: () {
//             Navigator.pop(context);
//           },
//           leadingIconColor: Color(0xffB8B8B8),
//           leadingText: "Back",
//           leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
//                 fontSize: 16,
//                 color: Color(0xffB8B8B8),
//               ),
//           text: "Payment Methods",
//           style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                 fontSize: 18,
//                 color: Color(0xff181818),
//               ),
//         ),
//         body: Column(
//           children: [
//             PaymentMethodWidget(
//               serviceFee: "\$200",
//               bookingFee: "\$2",
//               totalFee: "\$200",
//               onTap: () {
//                 showModalBottomSheet(
//                   context: context,
//                   isScrollControlled: true,
//                   backgroundColor: Colors.transparent,
//                   builder: (_) {
//                     return PaymentBottomSheet(
//                       totalFee: "202",
//                       onPayTap: () {
//                         Navigator.pop(context);
//                         context
//                             .read<CreatePaymentIntentCubit>()
//                             .startStripePayment(
//                               serviceId: "684fc57e18570a5c20a31e4e",
//                               amount: "202.00",
//                               userId: "685906031d26d5bd7157c346",
//                               providerId: "685906991d26d5bd7157c34f",
//                               customerId: "68402277fce24cc36309de4c",
//                               providerIdForBooking: "685906991d26d5bd7157c34f",
//                               serviceIdForBooking: "684fc57e18570a5c20a31e4e",
//                               type: "calendar",
//                               startDate: DateTime.now(),
//                               endDate: DateTime.now(),
//                               amountForBooking: "20",
//                               context: context,
//                             );
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/payment_method_widget.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_state.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/widgets/payment_bottom_sheet.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_cubit.dart';

class InstantBookingPaymentScreen extends StatelessWidget {
  const InstantBookingPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreatePaymentIntentCubit, CreatePaymentIntentState>(
      listener: (context, state) async {
        if (state is CreatePaymentIntentFailure) {
          SnackBarHelper.show(context, state.message,
              backgroundColor: PrimaryColors.lightGray);
        } else if (state is CreatePaymentIntentSuccess) {
        
          context.read<InstantBookingCubit>().createInstantBooking(
                customerId: "68402277fce24cc36309de4c",
                providerId: "685906991d26d5bd7157c34f",
                serviceId: "684fc57e18570a5c20a31e4e",
                type: "calendar",
                startDate: DateTime.now(),
                endDate: DateTime.now(),
                amount: "20",
               stripePaymentIntentId: state.stripePaymentIntentId, 
              );

          SnackBarHelper.show(context, "Your Booking has been confirmed!",
              backgroundColor: PrimaryColors.lightGray);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: PrimaryColors.grayScaffoldColor,
          appBar: CustomAppBar(
            leadingIcon: Icons.chevron_left,
            onTap: () {
              Navigator.pop(context);
            },
            leadingIconColor: const Color(0xffB8B8B8),
            leadingText: "Back",
            leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 16,
                  color: const Color(0xffB8B8B8),
                ),
            text: "Payment Methods",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 18,
                  color: const Color(0xff181818),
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
                                serviceId: "684fc57e18570a5c20a31e4e",
                                amount: "202.00",
                                userId: "685906031d26d5bd7157c346",
                                providerId: "685906991d26d5bd7157c34f",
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
      },
    );
  }
}
