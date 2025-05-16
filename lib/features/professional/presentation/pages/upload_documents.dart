import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/upload_documents_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UploadDocuments extends StatefulWidget {
  const UploadDocuments({super.key});

  @override
  State<UploadDocuments> createState() => _UploadDocumentsState();
}

class _UploadDocumentsState extends State<UploadDocuments> {
final List<UploadDocumentsModel> documentTypes = UploadDocumentsModel.all;
  @override
  void dispose() {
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
       onNextTap: () async {
  final cubit = context.read<UploadDocumentsCubit>();
  final selectedFiles = cubit.state.selectedFiles;

  final requiredDocs = documentTypes.map((e) => e).toSet();
  final uploadedDocs = selectedFiles.keys.toSet();

  final isAllDocumentsUploaded = uploadedDocs.containsAll(requiredDocs);

  if (!isAllDocumentsUploaded) {
    toast("Please upload all required documents before proceeding.");
    return;
  }

  await cubit.uploadAllDocuments();
  final state = cubit.state;
  final uploadCount = state.uploadedFiles.length;
  final total = documentTypes.length;

  if (uploadCount == total) {
    navigationService.to(name: Routes.PROFESSIONALBACKGROUNDCHECK);
  }
},
      ),
    
    );
  }
}
