import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_state.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/upload_documents_widget.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class UploadDocuments extends StatefulWidget {
  const UploadDocuments({super.key});

  @override
  State<UploadDocuments> createState() => _UploadDocumentsState();
}

class _UploadDocumentsState extends State<UploadDocuments> {
  final List<UploadDocumentsModel> documentTypes = [
    UploadDocumentsModel("Govt. Issued ID", [
      DocumentField("Full Name", "govtIdName"),
    ]),
    UploadDocumentsModel("Driving License", [
      DocumentField("Full Name", "drivingLicenseName"),
      DocumentField("License Number", "drivingLicenseNumber"),
    ]),
    UploadDocumentsModel("Passport", [
      DocumentField("Full Name", "passportName"),
      DocumentField("Passport Number", "passportNumber"),
    ]),
    UploadDocumentsModel("Birth Certificate", []),
    UploadDocumentsModel("EIN Document", []),
    UploadDocumentsModel(
      "SSN Number",
      [
        DocumentField("SSN Number", "ssnNumber"),
      ],
    ),
  ];
  @override
  void dispose() {
    context.read<UploadDocumentsCubit>().disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: PrimaryColors.lightBlack,
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: PrimaryColors.lightBlack,
            ),
        text: "Create Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: PrimaryColors.darkBlack,
            ),
      ),
      body: UploadDocumentsWidget(
        padding: EdgeInsets.symmetric(
          horizontal: 17,
        ),
        documentTypes: documentTypes,
        onNextTap: () {
          navigationService.to(name: Routes.PROFESSIONALREGISTERATIONSUCCESS);
        },
      ),
      // _body(),
    );
  }

  // Widget _body() {
  //   return BlocListener<UploadDocumentsCubit, UploadDocumentsState>(
  //     listener: (context, state) {
  //       if (state.expandedIndex != null) {
  //         final fields = documentTypes[state.expandedIndex!].fields;
  //         context.read<UploadDocumentsCubit>().initializeControllers(fields);
  //       }
  //     },
  //     child: ListView(
  //       padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 20),
  //       children: [
  //         const Gap(10),
  //         Text(
  //           "Upload Documents",
  //           style: Theme.of(context).textTheme.titleLarge?.copyWith(
  //                 fontSize: 25,
  //                 color: PrimaryColors.darkBlack,
  //               ),
  //         ),
  //         const Gap(10),
  //         Text(
  //           "Upload one of the following documents.",
  //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                 fontSize: 15,
  //                 color: PrimaryColors.lightBlack,
  //               ),
  //         ),
  //         const Gap(10),
  //         Text(
  //           "Disclaimer: This information will be used solely for verifying your identity and will not be used for any other purposes.",
  //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                 fontSize: 10,
  //                 color: PrimaryColors.lightRed,
  //               ),
  //         ),
  //         const Gap(20),
  //         BlocBuilder<UploadDocumentsCubit, UploadDocumentsState>(
  //           builder: (context, state) {
  //             return ListView.builder(
  //               itemCount: documentTypes.length,
  //               shrinkWrap: true,
  //               physics: const NeverScrollableScrollPhysics(),
  //               itemBuilder: (context, index) {
  //                 final docType = documentTypes[index];
  //                 final isExpanded = state.expandedIndex == index;

  //                 return GestureDetector(
  //                   onTap: () {
  //                     context.read<UploadDocumentsCubit>().toggleIndex(index);
  //                   },
  //                   child: AnimatedContainer(
  //                     duration: const Duration(milliseconds: 300),
  //                     margin: const EdgeInsets.only(bottom: 16),
  //                     padding: const EdgeInsets.only(left: 12, right: 12),
  //                     decoration: BoxDecoration(
  //                       color: PrimaryColors.documentscontainerColor,
  //                       borderRadius: AppBorderRadius.BORDER_RADIUS_8,
  //                       border: Border.all(
  //                         color: isExpanded
  //                             ? PrimaryColors.darkGreenColor
  //                             : PrimaryColors.dimBlack,
  //                       ),
  //                     ),
  //                     child: Column(
  //                       children: [
  //                         const Gap(13),
  //                         Row(
  //                           children: [
  //                             Icon(
  //                               isExpanded
  //                                   ? Icons.radio_button_checked
  //                                   : Icons.radio_button_off,
  //                               color: isExpanded
  //                                   ? PrimaryColors.darkGreenColor
  //                                   : PrimaryColors.lightDark,
  //                             ),
  //                             const Gap(10),
  //                             Expanded(
  //                               child: Text(
  //                                 docType.title,
  //                                 style: Theme.of(context)
  //                                     .textTheme
  //                                     .bodySmall
  //                                     ?.copyWith(
  //                                       color: PrimaryColors.darkBlack,
  //                                       fontSize: 18,
  //                                     ),
  //                               ),
  //                             ),
  //                             Icon(
  //                               Icons.badge_outlined,
  //                               color: PrimaryColors.darkBlack,
  //                             ),
  //                           ],
  //                         ),
  //                         const Gap(13),
  //                         if (isExpanded) ...[
  //                           Container(
  //                             padding: const EdgeInsets.symmetric(vertical: 10),
  //                             decoration: BoxDecoration(
  //                               color: PrimaryColors.documentscontainerColor,
  //                             ),
  //                             child: Column(
  //                               children: [
  //                                 if (docType.title != "SSN Number") ...[
  //                                   Container(
  //                                     padding: const EdgeInsets.symmetric(
  //                                         vertical: 23.0),
  //                                     width: double.infinity,
  //                                     decoration: BoxDecoration(
  //                                       color: PrimaryColors.whiteColor,
  //                                       borderRadius:
  //                                           AppBorderRadius.BORDER_RADIUS_8,
  //                                       border: Border.all(
  //                                           color: PrimaryColors.dimBlack),
  //                                     ),
  //                                     child: Column(
  //                                       children: [
  //                                         Icon(Icons.upload_rounded,
  //                                             color: Colors.cyan),
  //                                         const Gap(10),
  //                                         Text(
  //                                           "Choose to upload file",
  //                                           style: Theme.of(context)
  //                                               .textTheme
  //                                               .bodySmall
  //                                               ?.copyWith(
  //                                                 color:
  //                                                     PrimaryColors.darkBlack,
  //                                                 fontSize: 18,
  //                                               ),
  //                                         ),
  //                                         const Gap(5),
  //                                         Text(
  //                                           "Max Upload size 2mb.",
  //                                           style: Theme.of(context)
  //                                               .textTheme
  //                                               .bodySmall
  //                                               ?.copyWith(
  //                                                 color: PrimaryColors.dimGrey,
  //                                                 fontSize: 12,
  //                                               ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                 ],
  //                                 const Gap(10),
  //                                 ..._buildDocumentFields(
  //                                   context,
  //                                   docType,
  //                                   state,
  //                                   index,
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ],
  //                       ],
  //                     ),
  //                   ),
  //                 );
  //               },
  //             );
  //           },
  //         ),
  //         const Gap(20),
  //         ButtonWidget(
  //           borderRadius: 31,
  //           color: PrimaryColors.darkGreenColor,
  //           label: "Next",
  //           onTap: () {
  //             navigationService.to(
  //                 name: Routes.PROFESSIONALREGISTERATIONSUCCESS);
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // List<Widget> _buildDocumentFields(BuildContext context,
  //     UploadDocumentsModel docType, UploadDocumentsState state, int docIndex) {
  //   return docType.fields.map(
  //     (field) {
  //       final controller = state.controllers[field.key];

  //       return Padding(
  //         padding: const EdgeInsets.only(bottom: 10),
  //         child: Container(
  //           height: context.height * 0.06,
  //           color: PrimaryColors.whiteColor,
  //           child: TextField(
  //             style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                   color: PrimaryColors.darkBlack,
  //                 ),
  //             onChanged: (value) {},
  //             controller: controller,
  //             decoration: InputDecoration(
  //               hintText: field.label,
  //               contentPadding: EdgeInsets.all(7.0),
  //               hintStyle: Theme.of(context)
  //                   .textTheme
  //                   .bodySmall
  //                   ?.copyWith(color: PrimaryColors.dimGrey),
  //               border: OutlineInputBorder(
  //                 borderSide: BorderSide(color: PrimaryColors.dimBlack),
  //                 borderRadius: AppBorderRadius.BORDER_RADIUS_8,
  //               ),
  //               focusedBorder: OutlineInputBorder(
  //                 borderSide: BorderSide(color: PrimaryColors.dimBlack),
  //                 borderRadius: BorderRadius.circular(10),
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   ).toList();
  // }
}
