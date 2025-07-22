import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/transaction_analytics_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/wallet_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PaymentManagement extends StatelessWidget {
  const PaymentManagement({super.key});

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(20),
            _body(context),
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 21.0, vertical: 10.0),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WalletWidget(
          onTap1: () {
            navigationService.to(name: Routes.WIDHDRAWPAYMENTS);
          },
          onTap2: () {
            navigationService.to(name: Routes.ADDACCOUNTS);
          },
        ),
        const Gap(20),
        Text(
          "Transaction History",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 18,
                color: PrimaryColors.charcoalGray,
              ),
        ),
        const Gap(20),
        _date(context: context, text: "2024-12-11"),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.darkGreenColor,
          image: Assets.images.professional.downTr.path,
          text: "Service Payment",
          textId: "#67456456",
        ),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.unsuccessfulTextColor,
          image: Assets.images.professional.upTr.path,
          text: "Withdrawn",
          textId: "#67456456",
        ),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.unsuccessfulTextColor,
          image: Assets.images.professional.upTr.path,
          text: "Withdrawn",
          textId: "#67456456",
        ),
        const Gap(20),
        _date(context: context, text: "2024-12-11"),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.darkGreenColor,
          image: Assets.images.professional.downTr.path,
          text: "Service Payment",
          textId: "#67456456",
        ),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.unsuccessfulTextColor,
          image: Assets.images.professional.upTr.path,
          text: "Withdrawn",
          textId: "#67456456",
        ),
        const Gap(15),
        TransactionAnalyticsWidget(
          addedWidhdrawAmount: "+\$120",
          color: PrimaryColors.unsuccessfulTextColor,
          image: Assets.images.professional.upTr.path,
          text: "Withdrawn",
          textId: "#67456456",
        ),
      ],
    );
  }

  Widget _date({required BuildContext context, required String text}) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0xffB8B8B8),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                color: PrimaryColors.whiteColor),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7.0, vertical: 3.0),
              child: Text(
                text,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: 10, color: PrimaryColors.fullBlack),
              ),
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: Color(0xffB8B8B8),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
