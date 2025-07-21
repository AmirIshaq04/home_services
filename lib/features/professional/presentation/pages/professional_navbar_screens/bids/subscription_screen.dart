// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/core/utils/extensions.dart';
// import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
// import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
// import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/subscrption_card.dart';
// import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_cubit.dart';
// import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_state.dart';
// import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
// import 'package:beatask_flutter/gen/assets.gen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'package:gap/gap.dart';

// class SubscriptionScreen extends StatefulWidget {
//   const SubscriptionScreen({super.key});

//   @override
//   State<SubscriptionScreen> createState() => _SubscriptionScreenState();
// }

// class _SubscriptionScreenState extends State<SubscriptionScreen> {
//   CardFieldInputDetails? _card;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: PrimaryColors.grayScaffoldColor,
//         appBar: CustomAppBar(
//           backgrounColor: PrimaryColors.whiteColor,
//           leadingIcon: Icons.chevron_left,
//           onTap: () {
//             Navigator.pop(context);
//           },
//           leadingIconColor: const Color(0xffB8B8B8),
//           leadingText: "Back",
//           leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
//                 fontSize: 16,
//                 color: const Color(0xffB8B8B8),
//               ),
//           text: "Subscription",
//           style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                 fontSize: 18,
//                 color: const Color(0xff181818),
//               ),
//         ),
//         body: SafeArea(
//           child: SingleChildScrollView(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 21.0, vertical: 5.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _body(context),
//                 const Gap(20),
//                 CardField(
//                   onCardChanged: (card) {
//                     setState(() {
//                       _card = card;
//                     });
//                   },
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     labelText: 'Card Details',
//                     hintStyle: TextStyle(color: PrimaryColors.lightGray),
//                   ),
//                 ),
//                 const Gap(20),
//                 OrderStatusButton(
//                   outerPadding: EdgeInsets.zero,
//                   onTap: () async {
//                     // final cubit = context.read<CreateSubscriptionCubit>();
//                     // final state = cubit.state;
//                     // print("Card Details: $_card");
//                     // print("Card Complete: ${_card?.complete}");
//                     // print("Cubit state: $state");
//                     // if (_card == null || !_card!.complete) {
//                     //   print("Card incomplete");
//                     //   ScaffoldMessenger.of(context).showSnackBar(
//                     //     const SnackBar(
//                     //         content:
//                     //             Text('Please enter complete card details')),
//                     //   );
//                     //   return;
//                     // }

//                     // if (state is CreateSubscriptionSuccess) {
//                     //   final selectedType = state.selected;
//                     //   print("Selected type: $selectedType");

//                     //   if (selectedType == null) {
//                     //     print("No subscription type selected");
//                     //     ScaffoldMessenger.of(context).showSnackBar(
//                     //       const SnackBar(
//                     //           content:
//                     //               Text('Please select a subscription plan')),
//                     //     );
//                     //     return;
//                     //   }

//                     //   try {
//                     //     final billingDetails = BillingDetails(
//                     //       name: 'Amir',
//                     //       email: 'stripep@yopmail.com',
//                     //     );

//                     //     final paymentMethod =
//                     //         await Stripe.instance.createPaymentMethod(
//                     //       params: PaymentMethodParams.card(
//                     //         paymentMethodData: PaymentMethodData(
//                     //           billingDetails: billingDetails,
//                     //         ),
//                     //       ),
//                     //     );

//                     //     final selectedPlanId =
//                     //         selectedType == SelectedSubscriptionType.premium
//                     //             ? 'premium'
//                     //             : 'intro';

//                     //     final userId =
//                     //         '68495c92d81003bce427bde2'; // Replace as needed

//                     //     cubit.createSubscription(
//                     //       userId: userId,
//                     //       plan: selectedPlanId,
//                     //       paymentMethodId: paymentMethod.id,
//                     //     );
//                     //   } catch (e) {
//                     //     ScaffoldMessenger.of(context).showSnackBar(
//                     //       SnackBar(content: Text('Error: ${e.toString()}')),
//                     //     );
//                     //   }
//                     // }
//                   },
//                   borderColor: PrimaryColors.lightGray,
//                   height: context.height * 0.06,
//                   textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
//                       fontSize: 16, color: PrimaryColors.darkGreenColor),
//                   buttonColor: PrimaryColors.lightGreenColor,
//                   text: "Subscribe Now",
//                 ),
//                 const Gap(10),
//               ],
//             ),
//           ),
//         ));
//   }

//   Widget _body(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         const Gap(5),
//         ImageView(
//           Assets.images.professional.home.subs.path,
//           height: context.height * 0.15,
//         ),
//         Text(
//           "Get Quotes Credits",
//           style: Theme.of(context)
//               .textTheme
//               .titleMedium
//               ?.copyWith(fontSize: 21, color: PrimaryColors.darkBlack),
//         ),
//         const Gap(10),
//         Text(
//           textAlign: TextAlign.center,
//           "Before you can access the bid section, you have to subscribe to a package in order to send quotes to clients.",
//           style: Theme.of(context).textTheme.bodySmall?.copyWith(
//               fontSize: 11, color: PrimaryColors.darkBlack, height: 1.5),
//         ),
//         const Gap(30),
//         BlocBuilder<CreateSubscriptionCubit, CreateSubscriptionState>(
//           builder: (context, state) {
//             final selectedType =
//                 state is CreateSubscriptionSuccess ? state.selected : null;
//             return Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: SubscrptionCard(
//                     onTap: () {
//                       context
//                           .read<CreateSubscriptionCubit>()
//                           .selectedType(SelectedSubscriptionType.introductory);
//                     },
//                     selectedColorContainer:
//                         selectedType == SelectedSubscriptionType.introductory
//                             ? PrimaryColors.darkGreenColor
//                             : PrimaryColors.introductoryText,
//                     selectedColor:
//                         selectedType == SelectedSubscriptionType.introductory
//                             ? PrimaryColors.darkGreenColor
//                             : PrimaryColors.introductoryText,
//                     topText: "Introductory",
//                     monthText: "2",
//                     subsFee: "29.99",
//                     oldFee: "35.99",
//                     bottomText:
//                         "You are able to send unlimited quotes for two months at a discounted rate.",
//                   ),
//                 ),
//                 const Gap(10),
//                 Expanded(
//                   child: SubscrptionCard(
//                     selectedColor:
//                         selectedType == SelectedSubscriptionType.premium
//                             ? PrimaryColors.darkGreenColor
//                             : PrimaryColors.introductoryText,
//                     selectedColorContainer:
//                         selectedType == SelectedSubscriptionType.premium
//                             ? PrimaryColors.darkGreenColor
//                             : PrimaryColors.introductoryText,
//                     onTap: () {
//                       context
//                           .read<CreateSubscriptionCubit>()
//                           .selectedType(SelectedSubscriptionType.premium);
//                     },
//                     topText: "Premium",
//                     monthText: "1",
//                     subsFee: "49.99",
//                     oldFee: "54.99",
//                     bottomText:
//                         "You can send unlimited quotes, priority listings, advanced analytics such as being able to see when your quote was opened, reasons for rejection (consumer behaviour) early access to leads, priority support.",
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

import 'dart:async';

import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/subscrption_card.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_state.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final InAppPurchase _iap = InAppPurchase.instance;
  List<ProductDetails> _products = [];
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  @override
  void initState() {
    super.initState();
    _initializeIAP();
  }

  Future<void> _initializeIAP() async {
    final bool available = await _iap.isAvailable();
    print("Billing available: $available");
    if (!available) return;

    const Set<String> ids = {
      'com.beatask.premium_month',
      'com.beatask.intro_two_months',
    };

    final ProductDetailsResponse response = await _iap.queryProductDetails(ids);
    print("Product details: ${response.productDetails}");
    print("Error (if any): ${response.error?.message}");

    if (response.productDetails.isNotEmpty) {
      setState(() {
        _products = response.productDetails;
      });
    }

    _subscription =
        _iap.purchaseStream.listen((List<PurchaseDetails> purchases) {
      for (final purchase in purchases) {
        print("Purchase status: ${purchase.status}");
        print("Purchase product ID: ${purchase.productID}");
      }
    });
  }

  void _buyProduct(String productId) {
    final product = _products.firstWhere((p) => p.id == productId);
    final purchaseParam = PurchaseParam(productDetails: product);
    _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        leadingIcon: Icons.chevron_left,
        onTap: () => Navigator.pop(context),
        leadingIconColor: const Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: const Color(0xffB8B8B8),
            ),
        text: "Subscription",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: const Color(0xff181818),
            ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21.0, vertical: 5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _planOptionsWidget(context),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21.0, vertical: 10),
          child: OrderStatusButton(
            outerPadding: EdgeInsets.zero,
            onTap: () {
              // final cubit = context.read<CreateSubscriptionCubit>();
              // final state = cubit.state;

              // if (state is CreateSubscriptionSuccess) {
              //   final selectedType = state.selected;
              //   if (selectedType == null) {
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       const SnackBar(
              //           content: Text('Please select a subscription plan')),
              //     );
              //     return;
              //   }

              //   final productId =
              //       selectedType == SelectedSubscriptionType.premium
              //           ? 'com.beatask.premium_month'
              //           : 'com.beatask.intro_two_months';

              //   _buyProduct(productId);
              // }
              navigationService.to(name: Routes.SENDQUOTE);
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
        ),
      ),
    );
  }

  Widget _planOptionsWidget(BuildContext context) {
    return BlocBuilder<CreateSubscriptionCubit, CreateSubscriptionState>(
      builder: (context, state) {
        if (state is CreateSubscriptionSuccess) {
          return Column(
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
              const Gap(20),
              Container(
                height: context.height * 0.070,
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  border: Border.all(
                    color: PrimaryColors.lightGray,
                  ),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OrderStatusButton(
                        onTap: () {
                          context
                              .read<CreateSubscriptionCubit>()
                              .selectedType(SelectedSubscriptionType.basic);
                        },
                        textStyle:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 13,
                                  color: state.selected ==
                                          SelectedSubscriptionType.basic
                                      ? PrimaryColors.whiteColor
                                      : PrimaryColors.servicesHomeColor,
                                ),
                        height: context.height * 0.045,
                        buttonColor:
                            state.selected == SelectedSubscriptionType.basic
                                ? PrimaryColors.darkGreenColor
                                : PrimaryColors.whiteColor,
                        text: "Basic",
                      ),
                    ),
                    Expanded(
                      child: OrderStatusButton(
                        onTap: () {
                          context.read<CreateSubscriptionCubit>().selectedType(
                              SelectedSubscriptionType.introductory);
                        },
                        height: context.height * 0.045,
                        textStyle:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 13,
                                  color: state.selected ==
                                          SelectedSubscriptionType.introductory
                                      ? PrimaryColors.whiteColor
                                      : PrimaryColors.servicesHomeColor,
                                ),
                        buttonColor: state.selected ==
                                SelectedSubscriptionType.introductory
                            ? PrimaryColors.darkGreenColor
                            : PrimaryColors.whiteColor,
                        text: "Introductory",
                      ),
                    ),
                    Expanded(
                      child: OrderStatusButton(
                        onTap: () {
                          context
                              .read<CreateSubscriptionCubit>()
                              .selectedType(SelectedSubscriptionType.premium);
                        },
                        height: context.height * 0.045,
                        textStyle:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 13,
                                  color: state.selected ==
                                          SelectedSubscriptionType.premium
                                      ? PrimaryColors.whiteColor
                                      : PrimaryColors.servicesHomeColor,
                                ),
                        buttonColor:
                            state.selected == SelectedSubscriptionType.premium
                                ? PrimaryColors.darkGreenColor
                                : PrimaryColors.whiteColor,
                        text: "Premium",
                      ),
                    ),
                  ],
                ).padding(
                  EdgeInsets.symmetric(vertical: 5.0),
                ),
              ),
              const Gap(15),
              if (state.selected == SelectedSubscriptionType.basic)
                SubscriptionCard(
                  title: "Basic Plan",
                  price: "0.00",
                  duration: "Forever",
                  features: [
                    "Five quotes per month",
                    "Access all service categories",
                    "No payment required",
                  ],
                  isSelected: true,
                ),
              if (state.selected == SelectedSubscriptionType.introductory)
                SubscriptionCard(
                  title: "Introductory Plan",
                  price: "29.99",
                  originalPrice: "54.99",
                  duration: "Valid for 2 months",
                  isOffer: true,
                  features: [
                    "Enjoy unlimited quotes.",
                    "Enjoy Premium access with a 45% discount",
                    "Get priority listing in searches",
                    "See when your quote is opened",
                    "Early access to job posts",
                    "Access to analytics & support",
                  ],
                  isSelected: true,
                ),
              if (state.selected == SelectedSubscriptionType.premium)
                SubscriptionCard(
                  title: "Premium Plan",
                  price: "59.99",
                  duration: "Valid for 1 month",
                  features: [
                    "Enjoy unlimited quotes.",
                    "Ideal for active professionals.",
                    "Cancel anytime.",
                    "Get priority listing in searches.",
                    "See when your quote is opened.",
                    "Early access to job posts.",
                    "Access to analytics & support.",
                  ],
                  isSelected: true,
                ),
            ],
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}
