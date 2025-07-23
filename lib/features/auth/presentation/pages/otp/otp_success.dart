import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OtpSuccess extends StatefulWidget {
  const OtpSuccess({super.key});

  @override
  State<OtpSuccess> createState() => _OtpSuccessState();
}

class _OtpSuccessState extends State<OtpSuccess> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      navigationService.to(name: Routes.CUSTOMERDETAILSSCREEN);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      backgroundColor: Colors.white,
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageView(
                  Assets.images.userProfile.otpSuccessP.path,
                  height: context.height * 0.3,
                  width: context.width * 0.5,
                ),
                const Gap(30),
                Text(
                  "Success",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 36,
                        color: Color(0xff12CCB7),
                      ),
                ),
                Text(
                  "Signup Successful",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 18,
                        color: Color(0xffB8B8B8),
                      ),
                ),
              ],
            ),
          ),
        ),
        ButtonWidget(
          borderRadius: 31,
          color: Color(0xff12CCB7),
          label: "Enter Details",
          onTap: () {
            navigationService.to(name: Routes.ACCOUNTTYPE);
          },
        ),
      ],
    ).padding(
      EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
    );
  }
}
