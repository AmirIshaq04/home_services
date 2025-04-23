import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SendQuoteBid extends StatelessWidget {
  SendQuoteBid({super.key});
  final List<String> options = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showUnderline: true,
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
        text: "Send Quote",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),
        Text(
          "Enter Note",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 16, color: PrimaryColors.darkBlack),
        ),
        const Gap(10),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: TextField(
            cursorColor: PrimaryColors.paymentFeeColor,
            cursorHeight: 18,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Write here",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: PrimaryColors.darkBlack, fontSize: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
            ),
          ),
        ),
        const Gap(25),
        Text(
          "Selecte Service",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 16, color: PrimaryColors.darkBlack),
        ),
        const Gap(10),
        DropdownButtonFormField<String>(
          dropdownColor: PrimaryColors.whiteColor,
          hint: Text(
            'Choose Service',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.darkBlack,
                ),
          ),
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              borderSide: BorderSide(
                color: PrimaryColors.lightGray,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              borderSide: BorderSide(
                color: PrimaryColors.lightGray,
              ),
            ),
            hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.darkBlack,
                ),
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
          value: selectedValue,
          items: options.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.paymentFeeColor,
                    ),
              ),
            );
          }).toList(),
          onChanged: (newValue) {},
        ),
        const Gap(25),
        OrderStatusButton(
          outerPadding: EdgeInsets.zero,
          onTap: () {},
          borderColor: PrimaryColors.darkGreenColor,
          height: context.height * 0.06,
          textStyle: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 16, color: PrimaryColors.darkGreenColor),
          buttonColor: PrimaryColors.lightGreenColor,
          text: "Send Now",
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 21.0, vertical: 10.0),
    );
  }
}
