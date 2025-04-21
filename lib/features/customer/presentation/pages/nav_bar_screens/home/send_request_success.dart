import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/features/widgets/success_widget.dart';
import 'package:flutter/material.dart';

class SendRequestSuccess extends StatelessWidget {
  const SendRequestSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      body: SuccessWidget(
        text: "Request Posted. Soon you’ll get quotes.",
        haederText: "Success",
      ),
    );
  }
}
