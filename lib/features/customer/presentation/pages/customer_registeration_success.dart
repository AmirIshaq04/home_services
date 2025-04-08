import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/success_widget.dart';
import 'package:flutter/material.dart';

class CustomerRegisterationSuccess extends StatelessWidget {
  const CustomerRegisterationSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;
    print('Scaffold color: $scaffoldColor'); // Debug print
    print('Theme mode: ${Theme.of(context).brightness}'); // Debug print
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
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
        text: "Documents",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SuccessWidget(
        haederText: "Success",
        buttonText: "Next",
        text: "Registeration Successful",
        onTap: () {
          navigationService.to(name: Routes.CUSTOMERREGISTERATIONOTP);
        },
      ),
    );
  }
}
