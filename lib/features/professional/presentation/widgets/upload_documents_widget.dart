import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_state.dart';
import 'package:beatask_flutter/features/widgets/button.dart';

class UploadDocumentsWidget extends StatelessWidget {
  final List<UploadDocumentsModel> documentTypes;
  final VoidCallback? onNextTap;
  final bool isBottomSheet;
  final VoidCallback? cancel;
  final EdgeInsetsGeometry? padding;

  const UploadDocumentsWidget({
    super.key,
    required this.documentTypes,
    this.onNextTap,
    this.cancel,
    this.padding,
    this.isBottomSheet = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<UploadDocumentsCubit, UploadDocumentsState>(
      listener: (context, state) {
        if (state.expandedIndex != null) {
          final fields = documentTypes[state.expandedIndex!].fields;
          context.read<UploadDocumentsCubit>().initializeControllers(fields);
        }
      },
      child: ListView(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        children: [
          ListView(
            padding: padding,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            children: [
              const Gap(10),
              Text(
                "Upload Documents",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 25,
                      color: PrimaryColors.darkBlack,
                    ),
              ),
              const Gap(10),
              Text(
                "Upload one of the following documents.",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 15,
                      color: PrimaryColors.lightBlack,
                    ),
              ),
              const Gap(10),
              Text(
                "Disclaimer: This information will be used solely for verifying your identity and will not be used for any other purposes.",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      color: PrimaryColors.lightRed,
                    ),
              ),
              const Gap(20),
              BlocBuilder<UploadDocumentsCubit, UploadDocumentsState>(
                builder: (context, state) {
                  return ListView.builder(
                    itemCount: documentTypes.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final docType = documentTypes[index];
                      final isExpanded = state.expandedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          context
                              .read<UploadDocumentsCubit>()
                              .toggleIndex(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.only(left: 12, right: 12),
                          decoration: BoxDecoration(
                            color: PrimaryColors.documentscontainerColor,
                            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                            border: Border.all(
                              color: isExpanded
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.dimBlack,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Gap(13),
                              Row(
                                children: [
                                  Icon(
                                    isExpanded
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_off,
                                    color: isExpanded
                                        ? PrimaryColors.darkGreenColor
                                        : PrimaryColors.lightDark,
                                  ),
                                  const Gap(10),
                                  Expanded(
                                    child: Text(
                                      docType.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: PrimaryColors.darkBlack,
                                            fontSize: 18,
                                          ),
                                    ),
                                  ),
                                  const Icon(Icons.badge_outlined),
                                ],
                              ),
                              const Gap(13),
                              if (isExpanded) ...[
                                if (docType.title != "SSN Number") ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 23.0),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: PrimaryColors.whiteColor,
                                      borderRadius:
                                          AppBorderRadius.BORDER_RADIUS_8,
                                      border: Border.all(
                                          color: PrimaryColors.dimBlack),
                                    ),
                                    child: Column(
                                      children: [
                                        const Icon(Icons.upload_rounded,
                                            color: Colors.cyan),
                                        const Gap(10),
                                        Text(
                                          "Choose to upload file",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: PrimaryColors.darkBlack,
                                                fontSize: 18,
                                              ),
                                        ),
                                        const Gap(5),
                                        Text(
                                          "Max Upload size 2mb.",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: PrimaryColors.dimGrey,
                                                fontSize: 12,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                const Gap(10),
                                ..._buildDocumentFields(context, docType),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              const Gap(20),
            ],
          ),
          isBottomSheet
              ? BlocBuilder<ProfessionalProfileEditCubit,
                  ProfessionalProfileEditState>(
                  builder: (context, state) {
                    return Container(
                      width: context.width,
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
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: OrderStatusButton(
                                onTap: () {
                                  context
                                      .read<ProfessionalProfileEditCubit>()
                                      .editDocuments(EditingDocuments.cancel);
                                },
                                borderColor: PrimaryColors.lightGray,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 16,
                                      color: state.editingDocuments ==
                                              EditingDocuments.cancel
                                          ? PrimaryColors.whiteColor
                                          : PrimaryColors.darkPurple,
                                    ),
                                height: context.height * 0.06,
                                buttonColor: state.editingDocuments ==
                                        EditingDocuments.cancel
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
                                      .editDocuments(EditingDocuments.upload);
                                },
                                borderColor: PrimaryColors.lightGray,
                                height: context.height * 0.06,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 16,
                                      color: state.editingDocuments ==
                                              EditingDocuments.upload
                                          ? PrimaryColors.whiteColor
                                          : PrimaryColors.darkPurple,
                                    ),
                                buttonColor: state.editingDocuments ==
                                        EditingDocuments.upload
                                    ? PrimaryColors.darkGreenColor
                                    : PrimaryColors.whiteColor,
                                text: "Upload",
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                  ),
                  child: ButtonWidget(
                    borderRadius: 31,
                    color: PrimaryColors.darkGreenColor,
                    label: "Next",
                    onTap: onNextTap ?? () {},
                  ),
                ),
        ],
      ),
    );
  }

  List<Widget> _buildDocumentFields(
      BuildContext context, UploadDocumentsModel docType) {
    final state = context.read<UploadDocumentsCubit>().state;

    return docType.fields.map(
      (field) {
        final controller = state.controllers[field.key];

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Container(
            height: context.height * 0.06,
            color: PrimaryColors.whiteColor,
            child: TextField(
              controller: controller,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.darkBlack,
                  ),
              decoration: InputDecoration(
                hintText: field.label,
                contentPadding: const EdgeInsets.all(7.0),
                hintStyle: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: PrimaryColors.dimGrey),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: PrimaryColors.dimBlack),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: PrimaryColors.dimBlack),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        );
      },
    ).toList();
  }
}
