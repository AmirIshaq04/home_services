import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/uploading_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class NewService extends StatelessWidget {
  NewService({super.key});
  final List<String> options = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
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
        text: "New Service",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _body(context),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<ProfessionalProfileEditCubit,
          ProfessionalProfileEditState>(builder: (context, state) {
        return BottomAppBar(
          height: context.height * 0.10,
          color: PrimaryColors.whiteColor,
          child: OrderStatusButton(
            onTap: () {
              context
                  .read<ProfessionalProfileEditCubit>()
                  .profileSetupOption(ProfileInformationEdit.edit);
            },
            borderColor: PrimaryColors.lightGray,
            height: context.height * 0.05,
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 16,
                  color: PrimaryColors.whiteColor,
                ),
            buttonColor: PrimaryColors.darkGreenColor,
            text: "Save",
          ),
        );
      }),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "New Service",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 20,
                  ),
            ),
            const Gap(20),
            Text(
              "Service Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Name",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Text(
              "Service Category",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            DropdownButtonFormField<String>(
              dropdownColor: PrimaryColors.whiteColor,
              focusColor: PrimaryColors.whiteColor,
              icon: Icon(
                Icons.expand_more,
                color: PrimaryColors.paymentFeeColor,
              ),
              hint: Text(
                'Select Service Category',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.paymentFeeColor,
                    ),
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: PrimaryColors.whiteColor,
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
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
            const Gap(15),
            Text(
              "Relevant Skills",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            DropdownButtonFormField<String>(
              dropdownColor: PrimaryColors.whiteColor,
              focusColor: PrimaryColors.whiteColor,
              icon: Icon(
                Icons.expand_more,
                color: PrimaryColors.paymentFeeColor,
              ),
              hint: Text(
                'Choose Skills',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.paymentFeeColor,
                    ),
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: PrimaryColors.whiteColor,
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
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
            const Gap(15),
            Text(
              "Experience",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Experience in years",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Text(
              "Pricing",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Pricing",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Discounted Price",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.selectPaymentTextColor,
                        fontSize: 15,
                      ),
                ),
                Text(
                  "Optional",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.selectPaymentTextColor,
                        fontSize: 12,
                      ),
                ),
              ],
            ),
            const Gap(10),
            ProfileSetupTextfield(
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Pricing",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Text(
              "Upload Service Image",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            UploadingWidget(),
            const Gap(15),
            Text(
              "Certificate of Service",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            UploadingWidget(),
            const Gap(15),
            Text(
              "Service Description",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            Container(
              decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                  color: PrimaryColors.whiteColor),
              child: TextField(
                cursorColor: PrimaryColors.paymentFeeColor,
                cursorHeight: 18,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Write Description",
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
          ],
        ),
        Gap(10),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    );
  }
}
