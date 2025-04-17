import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
        text: "Privacy Policy",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      backgroundColor: PrimaryColors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Privacy & Policy",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: PrimaryColors.privacyPolicyColor,
                  ),
            ),
            const Gap(20),
            Text(
              """Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris ullamcorper mauris nulla. Maecenas scelerisque eget neque sit amet egestas. Nullam lorem enim, iaculis gravida venenatis ac, ultricies a velit. Integer viverra, felis non interdum pharetra, mauris felis condimentum tortor, et faucibus turpis mauris nec mauris. Curabitur iaculis condimentum laoreet. Nam tincidunt id neque quis lobortis. In pharetra placerat nisl at facilisis. Duis tincidunt bibendum tempus. Sed eget dui non dui pulvinar feugiat non in augue.
        
        Nam egestas nulla a sem accumsan, a imperdiet sem dapibus. Aliquam sed lacus posuere ipsum lobortis aliquam. Ut tristique in quam sit amet convallis. Ut sodales bibendum nulla ut ultricies. Phasellus urna mi, consequat sit amet lacinia et, varius vitae sapien. Nulla vehicula tempor leo in porta. Maecenas malesuada libero id pharetra tincidunt. Vivamus a aliquam urna, et varius purus. Nullam rhoncus finibus lacus, non porttitor lectus. Etiam rutrum vestibulum convallis. Proin dignissim metus vitae leo auctor, a bibendum sapien condimentum. Maecenas pulvinar, mi id pellentesque feugiat, felis erat dictum purus, vel iaculis lectus augue ac tellus. Aenean quis orci ante.
        Integer quis auctor nulla, a eleifend ligula. Cras convallis tortor massa. Suspendisse potenti. In gravida et sem ut venenatis. Aenean hendrerit ut libero non vulputate. Nullam semper eros nec est efficitur, quis condimentum eros sollicitudin. Quisque et lectus est. Integer et ligula vel dolor rutrum gravida. Vivamus cursus, risus nec blandit gravida, nisi ipsum aliquam mauris, vitae vulputate odio felis a ante. Pellentesque id mattis risus. Curabitur rutrum non neque et sollicitudin. Curabitur risus mi, mollis eget eleifend in, eleifend facilisis metus.
        
        Suspendisse iaculis tempus urna, eget fermentum neque sagittis imperdiet. Duis risus nisi, sodales ut posuere non, hendrerit nec sem. Aenean dictum augue eu odio laoreet, vel tincidunt purus venenatis. Fusce id condimentum lacus. Phasellus vehicula, dolor quis lobortis dictum, turpis turpis ullamcorper neque, nec sodales ex metus ut mauris. Vivamus sed faucibus leo. Vestibulum odio elit, semper sit amet justo ac, consequat blandit eros. Vivamus efficitur nisi et nisl viverra elementum. Phasellus maximus, ligula eget elementum hendrerit, diam tellus porttitor eros, nec facilisis urna turpis in risus. Morbi venenatis in mi a rhoncus. Donec eget urna quis tortor rhoncus auctor eu sed ligula.""",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.privacyPolicyColor,
                    fontSize: 12,
                  ),
            ),
            const Gap(20),
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        ),
      ),
    );
  }
}
