import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/widgets/custome_otp.dart';
import 'package:flutter/material.dart';

class CustomerRegisterationOtp extends StatelessWidget {
  const CustomerRegisterationOtp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomeOtp(
                onTap: () {
                  navigationService.to(name: Routes.BACKGROUNDCHECK);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
