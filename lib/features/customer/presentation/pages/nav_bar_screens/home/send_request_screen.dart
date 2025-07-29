import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/create_jobs/create_jobs_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/create_jobs/create_jobs_state.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SendRequestScreen extends StatefulWidget {
  const SendRequestScreen({super.key, this.selectedValue});
  final String? selectedValue;

  @override
  State<SendRequestScreen> createState() => _SendRequestScreenState();
}

class _SendRequestScreenState extends State<SendRequestScreen> {
  @override
  void initState() {
    context.read<ShowCategoriesCubit>().showCategories();
    super.initState();
  }

  String? _selectedCategoryId;
  final TextEditingController descriptionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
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
        text: "Service Request",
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
          child: BlocConsumer<CreateJobsCubit, CreateJobsState>(
              listener: (context, state) {
            if (state is CreateJobsSuccess) {
              // context.read<SendNotificationsCubit>().sendNotification(
              //       toUserId: "685906991d26d5bd7157c34f",
              //       title: "Job Created",
              //       type: "job",
              //       jobId: "job100",
              //       scheduledTime: DateTime.now(),
              //     );

              SnackBarHelper.show(context, "Job created successfully",
                  backgroundColor: PrimaryColors.whiteColor);
            } else if (state is CreateJobsFailure) {
              SnackBarHelper.show(
                context,
                state.error,
                backgroundColor: PrimaryColors.whiteColor,
              );
            }
          }, builder: (context, state) {
            final isLoading = state is CreateJobsLoading;
            return OrderStatusButton(
              onTap: () {
                if (_selectedCategoryId == null) {
                  SnackBarHelper.show(context, "Please select a category");
                  return;
                }
                final description = descriptionController.text.trim();
                context.read<CreateJobsCubit>().createJobs(
                      categoryId: _selectedCategoryId!,
                      description: description,
                    );
                descriptionController.clear();
              },
              height: context.height * 0.040,
              outerPadding: EdgeInsets.zero,
              buttonColor:
                  isLoading ? Colors.grey : PrimaryColors.darkGreenColor,
              text: isLoading ? "Posting..." : "Post Now",
              borderRadius: AppBorderRadius.BORDER_RADIUS_27,
              textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 18,
                    color: PrimaryColors.whiteColor,
                  ),
              borderColor:
                  isLoading ? Colors.grey : PrimaryColors.darkGreenColor,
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
        Center(
          child: ImageView(
            Assets.images.userProfile.facetimeMeeting.path,
            height: context.height * 0.2,
          ),
        ),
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
        BlocBuilder<ShowCategoriesCubit, ShowCategoriesState>(
            builder: (context, state) {
          if (state is ShowCategoriesLoaded) {
            final categories = state.categories;
            return DropdownButtonFormField<String>(
              dropdownColor: PrimaryColors.whiteColor,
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
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
              value: _selectedCategoryId,
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category.id,
                  child: Text(
                    category.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                _selectedCategoryId = newValue;
              },
            );
          }
          return SizedBox.shrink();
        }),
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
            style: TextStyle(color: PrimaryColors.darkBlack),
            controller: descriptionController,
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
