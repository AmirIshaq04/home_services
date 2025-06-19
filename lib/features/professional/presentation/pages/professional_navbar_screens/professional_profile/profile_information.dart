import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/upload_documents_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ProfileInformation extends StatelessWidget {
  ProfileInformation({super.key});
 final TextEditingController controller = TextEditingController();
  final List<UploadDocumentsModel> documentTypes = [
    // UploadDocumentsModel("Govt. Issued ID"),
    // UploadDocumentsModel("Driving License"),
    // UploadDocumentsModel("Passport"),
    // UploadDocumentsModel("Birth Certificate"),
    // UploadDocumentsModel("EIN Document"),
    // UploadDocumentsModel("SSN Number"),
    UploadDocumentsModel("Govt. Issued ID", "govtId"),
    UploadDocumentsModel("Driving Licens", "drivingLicense"),
    UploadDocumentsModel("Passport", "passport"),
    UploadDocumentsModel("Birth Certificate", "birthCertificate"),
    UploadDocumentsModel("EIN Document", "einDocument"),
    UploadDocumentsModel("SSN Number", "ssnNumber"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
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
        text: "Profile Information",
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
          ProfessionalProfileEditState>(
        builder: (context, state) {
          return BottomAppBar(
            color: PrimaryColors.whiteColor,
            child: Row(
              children: [
                Expanded(
                  child: OrderStatusButton(
                    onTap: () {
                      context
                          .read<ProfessionalProfileEditCubit>()
                          .profileSetupOption(ProfileInformationEdit.cancel);
                    },
                    borderColor: PrimaryColors.lightGray,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: state.profileSetupOptions ==
                                  ProfileInformationEdit.cancel
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkPurple,
                        ),
                    height: context.height * 0.06,
                    buttonColor: state.profileSetupOptions ==
                            ProfileInformationEdit.cancel
                        ? PrimaryColors.darkGreenColor
                        : PrimaryColors.whiteColor,
                    text: "Cancel",
                  ),
                ),
                Gap(10),
                Expanded(
                  child: OrderStatusButton(
                    onTap: () {
                      context
                          .read<ProfessionalProfileEditCubit>()
                          .profileSetupOption(ProfileInformationEdit.edit);
                    },
                    borderColor: PrimaryColors.lightGray,
                    height: context.height * 0.06,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: state.profileSetupOptions ==
                                  ProfileInformationEdit.edit
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkPurple,
                        ),
                    buttonColor:
                        state.profileSetupOptions == ProfileInformationEdit.edit
                            ? PrimaryColors.darkGreenColor
                            : PrimaryColors.whiteColor,
                    text: "Edit",
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 55,
              child: ImageView(Assets.images.userProfile.customerProfile.path)
                  .center(),
            ),
            Positioned(
              bottom: 4,
              right: 7,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: PrimaryColors.darkGreenColor,
                child: ImageView(
                  Assets.images.userProfile.pencil.path,
                  height: context.height * 0.012,
                ),
              ),
            )
          ],
        ),
        const Gap(30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Profile Information",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 19,
                  ),
            ),
            const Gap(30),
            Text(
              "Legal First Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              controller: controller,
            ),
            const Gap(15),
            Text(
              "Legal Last Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              controller: controller,
            ),
            const Gap(15),
            Text(
              "Email",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              controller: controller,
            ),
            const Gap(15),
            Text(
              "Phone Number",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              controller: controller,
            ),
            const Gap(15),
            Text(
              "Verifications",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              controller: controller,
              onTap: () {
                showBottomSheet(context);
              },
              suffixIcon: Icon(
                Icons.chevron_right,
                color: PrimaryColors.darkPurple,
              ),
              readOnly: true,
              hintText: "Other Documents",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
          ],
        ),
        Gap(10),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    );
  }

  showBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: PrimaryColors.whiteColor,
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<UploadDocumentsCubit>(),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.85,
              child: UploadDocumentsWidget(
                padding: EdgeInsets.symmetric(horizontal: 17, vertical: 20),
                documentTypes: documentTypes,
                isBottomSheet: true,
                cancel: () {
                  navigationService.back();
                },
                onNextTap: () {
                  navigationService.back();
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
