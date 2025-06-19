import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AddAccounts extends StatelessWidget {
   AddAccounts({super.key});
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
        text: "Payment",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: _body(context),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImageView(
          Assets.images.professional.cardlessWithdrawal.path,
          height: context.height * 0.4,
        ),
        const Gap(20),
        Text(
          "No Accounts",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 20,
                color: PrimaryColors.lightGray,
              ),
        ),
        const Gap(20),
        GestureDetector(
          onTap: () {
            showBookingSystemSheet(context);
          },
          child: Container(
            decoration: BoxDecoration(
              color: PrimaryColors.lightGreenColor,
              borderRadius: AppBorderRadius.BORDER_RADIUS_22,
              border: Border.all(
                color: PrimaryColors.darkGreenColor,
              ),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
              child: Text(
                "Add New Account",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.darkGreenColor,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void showBookingSystemSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: PrimaryColors.whiteColor,
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      )),
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Add Account',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 22,
                          color: PrimaryColors.selectPaymentTextColor,
                        ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      color: PrimaryColors.fullBlack,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              Gap(20),
              Text(
                'Account Holder Name',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
              ),
              const Gap(8),
              ProfileSetupTextfield(
                controller: controller,
                hintText: "Enter account name",
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.darkPurple,
                    ),
              ),
              Gap(20),
              Text(
                'Account Number',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
              ),
              const Gap(8),
              ProfileSetupTextfield(
                controller: controller,
                hintText: "Enter account number",
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.darkPurple,
                    ),
              ),
              Gap(20),
              Text(
                'Account Routing Number',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
              ),
              const Gap(8),
              ProfileSetupTextfield(
                controller: controller,
                hintText: "Enter account routing number",
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.darkPurple,
                    ),
              ),
              Gap(20),
              Text(
                'Bank Name',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
              ),
              const Gap(8),
              ProfileSetupTextfield(
                controller: controller,
                hintText: "Enter bank name",
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.darkPurple,
                    ),
              ),
              const Gap(30),
              OrderStatusButton(
                height: context.height * 0.060,
                outerPadding: EdgeInsets.zero,
                onTap: () {
                  navigationService.to(name: Routes.ACCOUNTS);
                },
                textColor: PrimaryColors.whiteColor,
                buttonColor: PrimaryColors.darkGreenColor,
                text: "Save",
                textStyle: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 16, color: PrimaryColors.whiteColor),
              ),
            ],
          ),
        );
      },
    );
  }
}
