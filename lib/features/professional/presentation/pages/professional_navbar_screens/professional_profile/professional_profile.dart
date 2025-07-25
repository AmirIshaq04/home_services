// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/core/routes/routes_service.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
// import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_cubit.dart';
// import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_state.dart';
// import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
// import 'package:beatask_flutter/gen/assets.gen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';
// import 'package:gap/gap.dart';

// class ProfessionalProfile extends StatefulWidget {
//   const ProfessionalProfile({super.key});

//   @override
//   State<ProfessionalProfile> createState() => _ProfessionalProfileState();
// }

// class _ProfessionalProfileState extends State<ProfessionalProfile> {
//   @override
//   void initState() {
//     final userId = "685906991d26d5bd7157c34f";
//     context.read<ShowNotificationsCubit>().unreadNotifications(userId: userId);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ProgressHUD(
//       backgroundColor: PrimaryColors.lightDark,
//       indicatorColor: PrimaryColors.darkGreenColor,
//       textStyle: TextStyle(
//         color: PrimaryColors.whiteColor,
//         fontSize: 16,
//         fontWeight: FontWeight.bold,
//       ),
//       child: Builder(
//         builder: (context) {
//           final progress = ProgressHUD.of(context);

//           return Scaffold(
//             backgroundColor: PrimaryColors.whiteColor,
//             appBar: CustomAppBar(
//               showUnderline: true,
//               text: "Profile",
//               style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                     fontSize: 18,
//                     color: const Color(0xff181818),
//                   ),
//             ),
//             body: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const Gap(40),
//                   TileWidget(
//                     text: "Get Paid",
//                     onTap: () async {
//                       // final userId = "68402277fce24cc36309de4c";

//                       // progress?.showWithText("Redirecting to stripe");

//                       // await context
//                       //     .read<StripeFeatureCubit>()
//                       //     .createStripeAccount(userId: userId);

//                       // final url = await context
//                       //     .read<AccountLinkCubit>()
//                       //     .accountLink(userId: userId);

//                       // progress?.dismiss();

//                       // debugPrint("Stripe Onboarding URL returned: $url");

//                       // if (url != null) {
//                       //   await context
//                       //       .read<AccountLinkCubit>()
//                       //       .openStripeOnboarding(context, url);
//                       // } else {
//                       //   kLog("URL is null. Something went wrong.");
//                       // }
//                     },
//                     image: Assets.images.userProfile.payment,
//                   ),
//                   const Gap(40),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(name: Routes.PROFILEINFORMATION);
//                     },
//                     text: "Profile Information",
//                     image: Assets.images.userProfile.smallPerson.path,
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(name: Routes.SERVICELISTING);
//                     },
//                     text: "Service Listing",
//                     image: Assets.images.userProfile.settings.path,
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(name: Routes.PROFESSIONALREVIEWS);
//                     },
//                     text: "Review & Ratings",
//                     image: Assets.images.userProfile.smallHeart.path,
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(name: Routes.PAYMENTMANAGEMENT);
//                     },
//                     text: "Payment Management",
//                     image: Assets.images.userProfile.starProfile.path,
//                   ),
//                   const Gap(10),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 21.0, vertical: 0),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             BlocBuilder<ShowNotificationsCubit,
//                                     ShowNotificationsState>(
//                                 builder: (context, state) {
//                               if (state
//                                   is ShowNotificationsUnreadCountSuccess) {
//                                 return Stack(
//                                   clipBehavior: Clip.none,
//                                   children: [
//                                     // ImageView(
//                                     //   Assets.images.userProfile.alert.path,
//                                     //   color: PrimaryColors.favoriteColor,
//                                     //   height: context.height * 0.030,
//                                     // ),
//                                     Icon(
//                                       Icons.notifications_none_outlined,
//                                       color: PrimaryColors.darkGreenColor,
//                                     ),

//                                     if (state.unreadCount > 0)
//                                       Positioned(
//                                         top: -4,
//                                         right: -2,
//                                         child: Container(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 6, vertical: 2),
//                                           decoration: BoxDecoration(
//                                             color: PrimaryColors.darkGreenColor,
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 color: Colors.white, width: 1),
//                                           ),
//                                           constraints: const BoxConstraints(
//                                             minWidth: 20,
//                                             minHeight: 16,
//                                           ),
//                                           child: Text(
//                                             '${state.unreadCount > 99 ? '99+' : state.unreadCount}',
//                                             textAlign: TextAlign.center,
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 10,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                   ],
//                                 );
//                               }
//                               return SizedBox.shrink();
//                             }),
//                             const Gap(13),
//                             Expanded(
//                               child: GestureDetector(
//                                 onTap: () {
//                                   navigationService.to(
//                                       name: Routes.SHOWNOTIFICATIONS);
//                                 },
//                                 child: Text(
//                                   "Notifications",
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .titleMedium
//                                       ?.copyWith(
//                                         fontSize: 16,
//                                         color: PrimaryColors.profileTileColor,
//                                       ),
//                                 ),
//                               ),
//                             ),
//                             Transform.translate(
//                               offset: const Offset(8, 0),
//                               child: Transform.scale(
//                                 scale: 0.7,
//                                 child: Switch(
//                                   activeColor: PrimaryColors.whiteColor,
//                                   activeTrackColor:
//                                       PrimaryColors.darkGreenColor,
//                                   value: true,
//                                   onChanged: (value) {},
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Divider(
//                           color: PrimaryColors.lightGray,
//                         )
//                       ],
//                     ),
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(name: Routes.DEACTIVATEPROFESSIONAL);
//                     },
//                     text: "Deactivate Account",
//                     textColor: PrimaryColors.deactivateColor,
//                     image: Assets.images.userProfile.deactivate.path,
//                     imageColor: PrimaryColors.deactivateColor,
//                     chevronColor: PrimaryColors.deactivateColor,
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {
//                       navigationService.to(
//                           name: Routes.DELETEACCOUNTPROFESSIONAL);
//                     },
//                     text: "Delete Account",
//                     textColor: PrimaryColors.unsuccessfulTextColor,
//                     image: Assets.images.userProfile.deleteProfile.path,
//                     imageColor: PrimaryColors.unsuccessfulTextColor,
//                     chevronColor: PrimaryColors.unsuccessfulTextColor,
//                   ),
//                   const Gap(25),
//                   TileWidget(
//                     onTap: () {},
//                     text: "Logout",
//                     image: Assets.images.userProfile.signOut.path,
//                   ),
//                   const Gap(40),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
