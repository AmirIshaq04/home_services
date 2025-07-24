import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/widgets/success_widget.dart';
import 'package:flutter/material.dart';

class AccountCreatedSuccessScreen extends StatefulWidget {
  const AccountCreatedSuccessScreen({super.key});

  @override
  State<AccountCreatedSuccessScreen> createState() =>
      _AccountCreatedSuccessScreenState();
}

class _AccountCreatedSuccessScreenState
    extends State<AccountCreatedSuccessScreen> {
  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      navigationService.to(name: Routes.CUSTOMERNAVBAR);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SuccessWidget(
        headerTextStyle: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(fontSize: 30, color: PrimaryColors.darkGreenColor),
        haederText: "Account Created Successfully",
        text: "Your account is now fully active.",
      ),
    );
  }
}
