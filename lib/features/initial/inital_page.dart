// import 'dart:async';
// import 'package:beatask_flutter/core/common/constants/storage_keys.dart';

// import 'package:beatask_flutter/core/services/storage/storage.dart';

// import 'package:flutter/material.dart';

// class InitialPage extends StatefulWidget {
//   const InitialPage({super.key});

//   @override
//   State<InitialPage> createState() => _InitialPageState();
// }

// class _InitialPageState extends State<InitialPage> {
//   @override
//   void initState() {
//     super.initState();
//     print("here the pin${StorageService.getValue(StorageKeys.savedPin)}");
//     // Timer(
//     //   const Duration(seconds: 2),
//     //   () {
//     //     if (StorageService.hasData(StorageKeys.savedPin)) {
//     //     } else {
//     //       navigate();
//     //     }
//     //   },
//     // );
//   }

//   // void navigate() {
//   //   if (StorageService.hasData(StorageKeys.user)) {
//   //     if (context.user?.type == Constants.employeeRef) {
//   //       navigationService.replace(name: Routes.HOME);
//   //     } else {
//   //       navigationService.replace(name: Routes.COMPANY_HOME);
//   //     }
//   //   }
//   // }

//   // @override
//   // Widget build(BuildContext context) {
//   //   return Scaffold(
//   //     body: (StorageService.hasData(StorageKeys.savedPin))
//   //         ? PinForm(
//   //             text: 'Enter Passcode',
//   //             subText: 'Please enter your passcode to continue',
//   //             buttonText: 'Submit',
//   //             onCompleted: (value) {
//   //               if (value == StorageService.getValue(StorageKeys.savedPin)) {
//   //                 navigate();
//   //               } else {
//   //                 toast('Your Pin is not correct, Please enter again');
//   //               }
//   //             })
//   //         : Column(
//   //             children: [
//   //               const Spacer(),
//   //               _body(context).padding(
//   //                   const EdgeInsets.only(left: 30.0, right: 30.0, bottom: 20)),
//   //             ],
//   //           ),
//   //   );
//   // }

// //   Widget _body(BuildContext context) {
// //     return Column(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         Column(
// //           mainAxisSize: MainAxisSize.min,
// //           crossAxisAlignment: CrossAxisAlignment.center,
// //           children: [
// //             Text(
// //               Strings.appName,
// //               style: Theme.of(context)
// //                   .textTheme
// //                   .titleSmall
// //                   ?.copyWith(fontSize: 24),
// //             ).gradient(colors: [
// //               Theme.of(context).colorScheme.primary,
// //               Theme.of(context).colorScheme.secondary,
// //             ]),
// //             const Gap(20),
// //             Text(
// //               textAlign: TextAlign.center,
// //               Strings.empoweringCompanies,
// //               style: Theme.of(context).textTheme.bodySmall?.copyWith(
// //                   fontSize: 10,
// //                   height: 1.5,
// //                   color: PrimaryColors.aiBasedTextColor),
// //             ),
// //           ],
// //         ).padding(const EdgeInsets.only(left: 35.0, right: 35.0)),
// //         const Gap(50),
// //         Row(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             ChoiceContainer(
// //               onTap: () {
// //                 navigationService.to(name: Routes.CANDIDATE_REGISTER);
// //               },
// //               title: Strings.findAJob,
// //               subTitle: Strings.iAmLookingForAJob,
// //               icon: Assets.images.onboarding.briefcase,
// //             ),
// //             const Gap(15),
// //             ChoiceContainer(
// //               onTap: () {
// //                 navigationService.to(name: Routes.COMPANY_REGISTER);
// //               },
// //               title: Strings.findEmployee,
// //               subTitle: Strings.weAreLookingForCandidate,
// //               icon: Assets.images.onboarding.people,
// //             ),
// //           ],
// //         ),
// //         const Gap(22),
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             const Spacer(),
// //             GestureDetector(
// //               onTap: () {
// //                 navigationService.to(name: Routes.LOGIN);
// //               },
// //               child: Text(
// //                 textAlign: TextAlign.center,
// //                 Strings.signIn,
// //                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
// //                       fontSize: 14,
// //                       color: PrimaryColors.secondary,
// //                     ),
// //               ),
// //             ),
// //           ],
// //         ),
// //         const Gap(46),
// //       ],
// //     );
// //   }
// }

// class SplashSceeen extends StatefulWidget {
//   SplashSceeen({super.key});

//   @override
//   State<SplashSceeen> createState() => _SplashSceeenState();
// }

// class _SplashSceeenState extends State<SplashSceeen> {
//   final PageController controller = PageController();
//   @override
//   void initState() {
//     super.initState();

//     print("here the pin${StorageService.getValue(StorageKeys.savedPin)}");
//     Timer(
//       const Duration(seconds: 2),
//       () {
//         // if (StorageService.hasData(StorageKeys.user)) {
//         //   if (StorageService.hasData(StorageKeys.savedPin)) {
//         //   } else {
//         //     navigate();
//         //   }
//         // } else {
//         //   navigationService.to(name: Routes.INITIAL);
//         // }
//       },
//     );
//   }

// //   void navigate() {
// //     if (StorageService.hasData(StorageKeys.user)) {
// //       if (context.user?.type == Constants.employeeRef) {
// //         navigationService.replace(name: Routes.HOME);
// //       } else {
// //         navigationService.replace(name: Routes.COMPANY_HOME);
// //       }
// //     }
// //   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:Column(
//         children: [],
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(
      const Duration(seconds: 2),
      () async {
        final userData = await StorageService.getValue(StorageKeys.user);
        if (userData != null) {
          final userModel =
              UserModel.fromJson(Map<String, dynamic>.from(userData));
          final accoutType = userModel.accountType;
          if (accoutType == "customer") {
            navigationService.to(name: Routes.CUSTOMERNAVBAR);
          } else {
            navigationService.to(name: Routes.PROFESSIONALNAVBAR);
          }
        } else {
            navigationService.to(name: Routes.ONBOARDING);
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(Assets.images.main.splashText).center(),
        ],
      ),
    );
  }
}
