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
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'dart:convert';    

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  bool showText = false;

  @override
  void initState() {
    super.initState();

    // Future.delayed(const Duration(seconds: 1), () {
    //   setState(() {
    //     showText = true;
    //   });
    // });

    // Timer(const Duration(seconds: 3), () async {
    //   final userData = await StorageService.getValue(StorageKeys.user);
    //   if (userData != null) {
    //     final userModel =
    //         UserModel.fromJson(Map<String, dynamic>.from(userData));
    //     final accoutType = userModel.accountType;
    //     if (accoutType == "customer") {
    //      //navigationService.to(name: Routes.PROFESSIONALNAVBAR);
    //       navigationService.to(name: Routes.CUSTOMERNAVBAR);
    //     } else {
    //       navigationService.to(name: Routes.CUSTOMERNAVBAR);
    //      //navigationService.to(name: Routes.PROFESSIONALNAVBAR);
    //     }
    //   } else {
    //     navigationService.to(name: Routes.ONBOARDING);
    //   }
    // });
    

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => showText = true);
    });

 
    Timer(const Duration(seconds: 3), _checkAuthAndNavigate);
  }

  Future<void> _checkAuthAndNavigate() async {
    try {

      final stored = StorageService.getValue<String>(StorageKeys.user);
      if (stored != null) {
        final userMap = jsonDecode(stored) as Map<String, dynamic>;
        final user    = User.fromJson(userMap);

        if (user.accountType == 'customer') {
          navigationService.replaceAll(name: Routes.CUSTOMERNAVBAR);
        } else {
          navigationService.replaceAll(name: Routes.PROFESSIONALNAVBAR);
        }
      } else {
        navigationService.replaceAll(name: Routes.ONBOARDING);
      }
    } catch (e, stack) {
      debugPrint('Splash error: $e\n$stack');
      navigationService.replaceAll(name: Routes.ONBOARDING);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final containerWidth = screenWidth * 0.55;
    final logoSize = screenWidth * 0.1;
    final paddingLeft = logoSize + 10;

    return Scaffold(
      backgroundColor: const Color(0xE5053138),
      body: Center(
        child: SizedBox(
          width: containerWidth,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              AnimatedAlign(
                alignment: showText ? Alignment.centerLeft : Alignment.center,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                child: ImageView(
                  Assets.images.main.beatIcon.path,
                  width: logoSize,
                  height: logoSize,
                ),
              ),
              AnimatedOpacity(
                opacity: showText ? 1 : 0,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                child: AnimatedSlide(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  offset: showText ? Offset.zero : const Offset(0.3, 0),
                  child: Padding(
                    padding: EdgeInsets.only(left: paddingLeft),
                    child: ImageView(
                      Assets.images.main.beataskTextWhite.path,
                      color: PrimaryColors.whiteColor,
                      height: screenWidth * 0.07,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
