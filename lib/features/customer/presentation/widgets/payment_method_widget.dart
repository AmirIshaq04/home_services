import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_cubit.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class PaymentMethodWidget extends StatelessWidget {
  final String serviceFee;
  final String bookingFee;
  final String totalFee;
  final Function() onTap;
  const PaymentMethodWidget(
      {super.key,
      required this.serviceFee,
      required this.onTap,
      required this.bookingFee,
      required this.totalFee});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(10),
              Text(
                "Select your method",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 20,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
              ),
              const Gap(15),
              _buildPaymentContainer(
                context: context,
                image: Assets.images.userProfile.payment,
                isSelected: true,
                onChanged: (value) {},
                text: "Credit/Debit Card",
              ),
              // const Gap(15),
              // _buildPaymentContainer(
              //   context: context,
              //   image: Assets.images.userProfile.moneyHand,
              //   isSelected: false,
              //   onChanged: (value) {},
              //   text: "Via Cash",
              // ),
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
          ),
          Spacer(),
          _paymentSummaryContainer(
              context: context,
              serviceFee: serviceFee,
              bookingFee: bookingFee,
              totalFee: totalFee),
        ],
      ),
    );
  }

  Widget _buildPaymentContainer({
    required BuildContext context,
    required String text,
    required String image,
    required bool isSelected,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
        border: Border.all(color: PrimaryColors.lightGray),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ImageView(
                image,
              ),
              Gap(10),
              Text(
                text,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 18,
                      color: PrimaryColors.servicesHomeColor,
                    ),
              ),
            ],
          ),
          Row(
            children: [
              Checkbox(
                checkColor: PrimaryColors.whiteColor,
                activeColor: PrimaryColors.darkGreenColor,
                shape: CircleBorder(),
                value: isSelected,
                side: BorderSide(color: PrimaryColors.lightGray),
                onChanged: onChanged,
              )
            ],
          )
        ],
      ).padding(
        EdgeInsets.only(left: 10.0, right: 5.0, bottom: 3.0, top: 3.0),
      ),
    );
  }

  Widget _paymentSummaryContainer({
    required BuildContext context,
    required String serviceFee,
    required String bookingFee,
    required String totalFee,
  }) {
    return Container(
      decoration: BoxDecoration(color: PrimaryColors.whiteColor),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: PrimaryColors.lightGray),
                  color: Color(0xffF9F9F9),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_8),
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
                  Gap(5),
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
                  Gap(8),
                  Divider(
                    color: PrimaryColors.lightGray,
                  ),
                  Gap(8),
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
                EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
              ),
            ),
            const Gap(20),
            ButtonWidget(
                color: PrimaryColors.darkGreenColor,
                borderRadius: 31,
                label: "Send Request",
                onTap: onTap),
          ],
        ),
      ),
    );
  }
}
