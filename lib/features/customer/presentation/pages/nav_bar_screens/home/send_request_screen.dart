import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/send/send_notification_state.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/send/send_notifications_cubit.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SendRequestScreen extends StatelessWidget {
  SendRequestScreen({super.key, this.selectedValue});
  final List<String> options = ['Option 1', 'Option 2', 'Option 3'];
  final String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F8F8),
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {},
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Calendar Booking",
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
          child: BlocConsumer<SendNotificationsCubit, SendNotificationState>(
              listener: (context, state) {
            if (state is SendNotificationFailure) {
              SnackBarHelper.show(
                context,
                state.error,
                backgroundColor: PrimaryColors.lightGray,
              );
            }
          }, builder: (context, state) {
            // if (state is SendNotificationsLoading) {
            //   return Center(
            //     child: CircularProgressIndicator(
            //       color: PrimaryColors.darkGreenColor,
            //     ),
            //   );
            // }
            return OrderStatusButton(
              onTap: () {
                final toUserId = "685906991d26d5bd7157c34f";
                final title = "second job";
                final type = "job";
                final jobId = "job100";
                final scheduledTime = DateTime.now();
                context.read<SendNotificationsCubit>().sendNotification(
                    toUserId: toUserId,
                    title: title,
                    type: type,
                    jobId: jobId,
                    scheduledTime: scheduledTime);
                //  navigationService.to(name: Routes.SENDREQUESTSUCCESS);
              },
              height: context.height * 0.040,
              outerPadding: EdgeInsets.zero,
              buttonColor: PrimaryColors.darkGreenColor,
              text: "Post Now",
              borderRadius: AppBorderRadius.BORDER_RADIUS_27,
              textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 18,
                    color: PrimaryColors.whiteColor,
                  ),
              borderColor: PrimaryColors.darkGreenColor,
              padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
            );
          }),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _body(context),
            const Gap(30),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(30),
        ImageView(
          Assets.images.userProfile.facetimeMeeting.path,
          height: context.height * 0.2,
        ).center(),
        Gap(15),
        Text(
          "Request a Service",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 24,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(10),
        Text(
          "Here you can make a service request, specifying your needs and requirements. Service providers will be able to view and submit bids. You can compare offers, and select the best fit.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 14,
                color: PrimaryColors.darkPurple,
              ),
        ),
        const Gap(15),
        Text(
          "Service Category",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(15),
        DropdownButtonFormField<String>(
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
        Text(
          "Description",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        Gap(10),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: TextField(
            cursorColor: PrimaryColors.paymentFeeColor,
            cursorHeight: 18,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Write instructions",
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.paymentFeeColor, fontSize: 14),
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
    ).padding(
      EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
    );
  }
}
