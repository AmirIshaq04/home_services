import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/accounts_payment_card.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WidhdrawPayment extends StatelessWidget {
   WidhdrawPayment({super.key});
 final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        showUnderline: true,
        backgrounColor: PrimaryColors.whiteColor,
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
        text: "Widhdraw",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      bottomNavigationBar: Container(
        height: context.height * 0.10,
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: Offset(0, -3),
              blurRadius: 6,
            ),
          ],
        ),
        child: BottomAppBar(
          color: PrimaryColors.whiteColor,
          child: Row(
            children: [
              Expanded(
                child: OrderStatusButton(
                  onTap: () {},
                  borderColor: PrimaryColors.lightGray,
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 16, color: PrimaryColors.whiteColor),
                  height: context.height * 0.08,
                  buttonColor: PrimaryColors.darkGreenColor,
                  text: "Continue",
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _body(context),
          AccountsPaymentCard(
            logoPath: Assets.images.professional.stripe.path,
            title: 'Stripe',
            subtitle: 'jmscorp@email.com',
            showRadio: true,
            isSelected: true,
            onTap: () {},
          ),
          AccountsPaymentCard(
            logoPath: Assets.images.professional.city.path,
            title: 'Citi Bank',
            subtitle: 'jmscorp@email.com',
            showRadio: true,
            isSelected: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Enter Amount",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            Text(
              "Avaiable \$120",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 12,
                  ),
            ),
          ],
        ),
        const Gap(5),
        ProfileSetupTextfield(
          controller: controller,
          backgroundColor: PrimaryColors.whiteColor,
          hintText: "\$",
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
        ),
        const Gap(10),
        Text(
          "Select Account",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: PrimaryColors.selectPaymentTextColor,
                fontSize: 16,
              ),
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 21.0, vertical: 10.0),
    );
  }
}
