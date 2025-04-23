import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/subscrption_card.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
            onTap: () {
              navigationService.to(name: Routes.SENDQOUTEBID);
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
        BlocBuilder<SubscriptionCubit, SubscriptionCubitState>(
            builder: (context, state) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SubscrptionCard(
                  onTap: () {
                    context
                        .read<SubscriptionCubit>()
                        .selectedType(SelectedSubscriptionType.introductory);
                  },
                  selectedColorContainer:
                      state.selected == SelectedSubscriptionType.introductory
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  selectedColor:
                      state.selected == SelectedSubscriptionType.introductory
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
                      state.selected == SelectedSubscriptionType.premium
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  selectedColorContainer:
                      state.selected == SelectedSubscriptionType.premium
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.introductoryText,
                  onTap: () {
                    context
                        .read<SubscriptionCubit>()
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
