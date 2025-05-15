import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/upload_documents_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class UploadDocuments extends StatefulWidget {
  const UploadDocuments({super.key});

  @override
  State<UploadDocuments> createState() => _UploadDocumentsState();
}

class _UploadDocumentsState extends State<UploadDocuments> {
  final List<UploadDocumentsModel> documentTypes = [
    UploadDocumentsModel("Govt. Issued ID", "govtId"),
    UploadDocumentsModel("Driving Licens", "drivingLicense"),
    UploadDocumentsModel("Passport", "passport"),
    UploadDocumentsModel("Birth Certificate", "birthCertificate"),
    UploadDocumentsModel("EIN Document", "einDocument"),
    UploadDocumentsModel("SSN Number", "ssnNumber"),
  ];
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
        onNextTap: () {
         
        },
      ),
      // _body(),
    );
  }
}
