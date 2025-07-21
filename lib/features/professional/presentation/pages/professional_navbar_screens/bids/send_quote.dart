import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/quote_status_screen.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/common/theme/primary_colors.dart';

class SendQuote extends StatelessWidget {
  SendQuote({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: PrimaryColors.grayScaffoldColor,
        appBar: CustomAppBar(
          backgrounColor: PrimaryColors.whiteColor,
          leadingIcon: Icons.chevron_left,
          onTap: () {
            //navigationService.to(name: Routes.ONBOARDING);
          },
          leadingIconColor: const Color(0xffB8B8B8),
          leadingText: "Back",
          leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 16,
                color: const Color(0xffB8B8B8),
              ),
          text: "Send Quote",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 18,
                color: const Color(0xff181818),
              ),
        ),
        body: Column(
          children: [
            Expanded(
              child: _body(context),
            ),
            OrderStatusButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuoteStatusScreen(
                        isSubscribed: true,
                      ),
                    ),
                  );
                },
                borderColor: PrimaryColors.darkGreenColor,
                height: context.height * 0.061,
                text: "Send Now",
                textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 15, color: PrimaryColors.darkGreenColor),
                buttonColor: PrimaryColors.lightGreenColor),
          ],
        ).padding(EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0)));
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Service",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "Choose Service",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
        const Gap(15),
        Text(
          "Quote Amount",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "\$10",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
        const Gap(15),
        Text(
          "Extra Charges",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "\$10",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
        const Gap(15),
        Text(
          "Availability",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "yes",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
        const Gap(15),
        Text(
          "Estimated Duration",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "3 days",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
        const Gap(15),
        Text(
          "Description",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16, color: PrimaryColors.selectPaymentTextColor),
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          hintText: "write here",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: PrimaryColors.servicesHomeColor),
        ),
      ],
    );
  }
}
