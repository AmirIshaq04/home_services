import 'dart:io';

import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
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
  Future<void> _pickAndStoreFile(
      BuildContext context, UploadDocumentsModel docType) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      final file = File(result.files.single.path!);

      // Just store locally, no API call here
      context.read<UploadDocumentsCubit>().storeSelectedFile(
            documentType: docType,
            file: file,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UploadDocumentsCubit, UploadDocumentsState>(
      listener: (context, state) {},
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

                      return AnimatedContainer(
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
                            GestureDetector(
                              onTap: () {
                                context
                                    .read<UploadDocumentsCubit>()
                                    .toggleIndex(index);
                              },
                              child: Row(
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
                            ),
                            const Gap(13),
                            if (isExpanded) ...[
                              state.selectedFiles.containsKey(docType)
                                  ? _buildFilePreview(context,
                                      state.selectedFiles[docType]!, docType)
                                  : InkWell(
                                      onTap: () =>
                                          _pickAndStoreFile(context, docType),
                                      child: Container(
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
                                            docType.title == "SSN Number"
                                                ? const Icon(Icons.lock_outline,
                                                    color: Colors.cyan)
                                                : const Icon(
                                                    Icons.upload_rounded,
                                                    color: Colors.cyan),
                                            const Gap(10),
                                            Text(
                                              docType.title == "SSN Number"
                                                  ? "Secure SSN Verification"
                                                  : "Choose to upload file",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color:
                                                        PrimaryColors.darkBlack,
                                                    fontSize: 18,
                                                  ),
                                            ),
                                            const Gap(5),
                                            Text(
                                              docType.title == "SSN Number"
                                                  ? "Your information is encrypted and secure"
                                                  : "Max Upload size 2mb.",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color:
                                                        PrimaryColors.dimGrey,
                                                    fontSize: 12,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              const Gap(10),
                            ]
                          ],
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
              ? _bottomSheetConatiner(context)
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

  Widget _buildFilePreview(
      BuildContext context, File file, UploadDocumentsModel docType) {
    final isImage =
        ['.jpg', '.jpeg', '.png'].any(file.path.toLowerCase().endsWith);

    return InkWell(
      onTap: () => _pickAndStoreFile(context, docType),
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          border: Border.all(color: PrimaryColors.dimBlack),
        ),
        child: ClipRRect(
          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          child: isImage
              ? SizedBox.expand(
                  child: Image.file(
                    file,
                    fit: BoxFit.cover,
                  ),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.picture_as_pdf, size: 48, color: Colors.red),
                    Text(file.path.split('/').last),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _bottomSheetConatiner(BuildContext context) {
    return BlocBuilder<ProfessionalProfileEditCubit,
        ProfessionalProfileEditState>(builder: (context, state) {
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
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16,
                        color: state.editingDocuments == EditingDocuments.cancel
                            ? PrimaryColors.whiteColor
                            : PrimaryColors.darkPurple,
                      ),
                  height: context.height * 0.06,
                  buttonColor: state.editingDocuments == EditingDocuments.cancel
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
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16,
                        color: state.editingDocuments == EditingDocuments.upload
                            ? PrimaryColors.whiteColor
                            : PrimaryColors.darkPurple,
                      ),
                  buttonColor: state.editingDocuments == EditingDocuments.upload
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.whiteColor,
                  text: "Upload",
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
