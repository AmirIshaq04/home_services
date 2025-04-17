import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';

class PaymentSummary extends StatelessWidget {
  final String serviceFee;
  final String bookingFee;
  final String totalFee;
  final VoidCallback onSendRequest;

  const PaymentSummary({
    super.key,
    required this.serviceFee,
    required this.bookingFee,
    required this.totalFee,
    required this.onSendRequest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: PrimaryColors.lightGray),
                color: const Color(0xffF9F9F9),
                borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Service",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 18,
                              color: PrimaryColors.paymentFeeColor,
                            ),
                      ),
                      Text(
                        serviceFee,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 18,
                                  color: PrimaryColors.paymentFeeColor,
                                ),
                      ),
                    ],
                  ),
                  const Gap(5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Booking Fee",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 18,
                              color: PrimaryColors.paymentFeeColor,
                            ),
                      ),
                      Text(
                        bookingFee,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 18,
                                  color: PrimaryColors.paymentFeeColor,
                                ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  Divider(color: PrimaryColors.lightGray),
                  const Gap(8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 18,
                              color: PrimaryColors.paymentFeeColor,
                            ),
                      ),
                      Text(
                        totalFee,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 18,
                                  color: PrimaryColors.darkGreenColor,
                                ),
                      ),
                    ],
                  ),
                ],
              ).padding(
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
              ),
            ),
            const Gap(20),
            ButtonWidget(
              color: PrimaryColors.darkGreenColor,
              borderRadius: 31,
              label: "Send Request",
              onTap: onSendRequest,
            ),
          ],
        ),
      ),
    );
  }
}
