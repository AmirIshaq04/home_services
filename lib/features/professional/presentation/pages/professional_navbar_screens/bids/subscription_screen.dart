import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/subscrption_card.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_state.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_state.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:gap/gap.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        leadingIcon: Icons.chevron_left,
        onTap: () {},
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Subscription",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _body(context),
          ),
          OrderStatusButton(
            outerPadding: EdgeInsets.zero,
            onTap: () async {
                final cubit = context.read<CreateSubscriptionCubit>();
  final selected = cubit.state is CreateSubscriptionSuccess
      ? (cubit.state as CreateSubscriptionSuccess).selected
      : null;

  if (selected == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Please select a subscription plan.')),
    );
    return;
  }

  final userId = '68402b3dfce24cc36309de5f';
  final providerId = '68402277fce24cc36309de4c';
  final planAmount = selected == SelectedSubscriptionType.introductory
      ? '2999'
      : '4999';
  final planType = selected == SelectedSubscriptionType.introductory
      ? 'introductory'
      : 'premium';

  try {
    // STEP 1: Create billing details
    final billingDetails = BillingDetails(
      email: 'test@example.com',
      phone: '+1234567890',
      name: 'Test User',
    );

    // STEP 2: Create Payment Method
    final paymentMethod = await Stripe.instance.createPaymentMethod(
      params: PaymentMethodParams.card(
        paymentMethodData: PaymentMethodData(
          billingDetails: billingDetails,
        ),
      ),
    );

    final paymentMethodId = paymentMethod.id;

    // STEP 3: Create Payment Intent via Cubit
    final paymentIntentCubit = context.read<CreatePaymentIntentCubit>();
    await paymentIntentCubit.createPaymentIntent(
      amount: planAmount,
      userId: userId,
      providerId: providerId,
      paymentethodId: paymentMethodId,
    );

    // STEP 4: Confirm Payment
    final state = paymentIntentCubit.state;
    if (state is CreatePaymentIntentSuccess) {
      final clientSecret = state.clientSecret;

      await Stripe.instance.confirmPayment(
        paymentIntentClientSecret: clientSecret,
        data: PaymentMethodParams.cardFromMethodId(
          paymentMethodData: PaymentMethodDataCardFromMethod(
            paymentMethodId: paymentMethodId,
          ),
        ),
      );

      // STEP 5: Create Subscription
      cubit.createSubscription(
        userId: userId,
        plan: planType,
        paymentMethodId: paymentMethodId,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to get payment intent')),
      );
    }
  } catch (e) {
    print('Payment failed: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Payment failed')),
    );
  }
              //  >>
              // final cubit = context.read<CreateSubscriptionCubit>();
              // final selected = cubit.state is CreateSubscriptionSuccess
              //     ? (cubit.state as CreateSubscriptionSuccess).selected
              //     : null;

              // if (selected == null) {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(content: Text('Please select a subscription plan.')),
              //   );
              //   return;
              // }

              // final userId = '68402b3dfce24cc36309de5f';
              // final providerId =
              //     '68402277fce24cc36309de4c'; // e.g., the current professional's id
              // final planAmount =
              //     selected == SelectedSubscriptionType.introductory
              //         ? '2999'
              //         : '4999'; // Stripe uses cents
              // final planType = selected == SelectedSubscriptionType.introductory
              //     ? 'introductory'
              //     : 'premium';

              // try {
              //   final paymentIntentCubit =
              //       context.read<CreatePaymentIntentCubit>();

              //   // Call your cubit to create Payment Intent
              //   await paymentIntentCubit.createPaymentIntent(
              //     amount: planAmount,
              //     userId: userId,
              //     providerId: providerId,
              //     paymentethodId:
              //         '',
              //   );

              //   // You must retrieve clientSecret from state or result
              //   final state = paymentIntentCubit.state;
              //   if (state is CreatePaymentIntentSuccess) {
              //     final clientSecret = state.clientSecret;

              //     // Initialize Stripe Payment Sheet
              //     await Stripe.instance.initPaymentSheet(
              //       paymentSheetParameters: SetupPaymentSheetParameters(
              //         paymentIntentClientSecret: clientSecret,
              //         merchantDisplayName: 'Beatask',
              //         style: ThemeMode.light,
              //       ),
              //     );

              //     // Present the payment sheet
              //     await Stripe.instance.presentPaymentSheet();

              //     // Call subscription API after successful payment
              //     cubit.createSubscription(
              //       userId: userId,
              //       plan: planType,
              //       paymentMethodId: '', // optional if required
              //     );
              //   } else {
              //     // Show error
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       SnackBar(content: Text('Failed to get payment intent')),
              //     );
              //   }
              // } catch (e) {
              //   print('Payment failed: $e');
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(content: Text('Payment failed')),
              //   );
              // }

//>>
              // final cubit = context.read<CreateSubscriptionCubit>();
              // final selected = cubit.state is CreateSubscriptionSuccess
              //     ? (cubit.state as CreateSubscriptionSuccess).selected
              //     : null;
              // if (selected == null) {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(content: Text('Please select a subscription plan.')),
              //   );
              //   return;
              // }
              // final userId = "68402b3dfce24cc36309de5f";
              // final plan = selected == SelectedSubscriptionType.introductory
              //     ? "introductory"
              //     : "premium";
              // final paymentMethodId =
              //     "your-payment-method"; // Get from Stripe/payment flow
              // cubit.createSubscription(
              //     userId: userId, plan: plan, paymentMethodId: paymentMethodId);
              // navigationService.to(name: Routes.SENDQOUTEBID);
            },
            borderColor: PrimaryColors.lightGray,
            height: context.height * 0.06,
            textStyle: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontSize: 16, color: PrimaryColors.darkGreenColor),
            buttonColor: PrimaryColors.lightGreenColor,
            text: "Subscribe Now",
          ),
          const Gap(5),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 21.0, vertical: 5.0),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Gap(5),
        ImageView(
          Assets.images.professional.home.subs.path,
          height: context.height * 0.15,
        ),
        Text(
          "Get Quotes Credits",
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontSize: 21, color: PrimaryColors.darkBlack),
        ),
        Gap(10),
        Text(
          textAlign: TextAlign.center,
          "Before you can access the bid section, you have to subscribe to a package in order to send quotes to clients.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 11, color: PrimaryColors.darkBlack, height: 1.5),
        ),
        Gap(30),
        BlocBuilder<CreateSubscriptionCubit, CreateSubscriptionState>(
            builder: (context, state) {
          final selectedType =
              state is CreateSubscriptionSuccess ? state.selected : null;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SubscrptionCard(
                  onTap: () {
                    context
                        .read<CreateSubscriptionCubit>()
                        .selectedType(SelectedSubscriptionType.introductory);
                  },
                  selectedColorContainer:
                      selectedType == SelectedSubscriptionType.introductory
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  selectedColor:
                      selectedType == SelectedSubscriptionType.introductory
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  topText: "Introductory",
                  monthText: "2",
                  subsFee: "29.99",
                  oldFee: "35.99",
                  bottomText:
                      "You are able to send unlimited quotes for two months at a discounted rate.",
                ),
              ),
              const Gap(10),
              Expanded(
                child: SubscrptionCard(
                  selectedColor:
                      selectedType == SelectedSubscriptionType.premium
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  selectedColorContainer:
                      selectedType == SelectedSubscriptionType.premium
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  onTap: () {
                    context
                        .read<CreateSubscriptionCubit>()
                        .selectedType(SelectedSubscriptionType.premium);
                  },
                  topText: "Premium",
                  monthText: "1",
                  subsFee: "49.99",
                  oldFee: "54.99",
                  bottomText:
                      "You can send unlimited quotes, priority listings, advanced analytics such as being able to see when your quote was opened, reasons for rejection (consumer behaviour) early access to leads, priority support.",
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
}
