// import 'package:beatask_flutter/core/common/theme/border_radius.dart';
// import 'package:beatask_flutter/core/routes/routes_service.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:beatask_flutter/core/utils/extensions.dart';
// import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
// import 'package:beatask_flutter/features/auth/presentation/pages/widgets/account_type_widget.dart';
// import 'package:beatask_flutter/features/widgets/button.dart';
// import 'package:beatask_flutter/gen/assets.gen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:gap/gap.dart';

// class AccountType extends StatelessWidget {
//   const AccountType({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: _body(context),
//     );
//   }

//   Widget _body(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ImageView(
//           Assets.images.main.forgotPasswordHeader.path,
//           width: double.infinity,
//           height: context.height * 0.32,
//           fit: BoxFit.cover,
//         ),
//         const Gap(78),
//         BlocBuilder<AccountTypeCubit, AccountTypeState>(
//             builder: (context, state) {
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Account Type",
//                 style: Theme.of(context).textTheme.titleSmall?.copyWith(
//                       fontSize: 30,
//                       color: Color(0xff181818),
//                     ),
//               ),
//               const Gap(43),
//               AccountTypeWidget(
//                 selected: state.selected == SelectedAccountType.custommer,
//                 type: SelectedAccountType.custommer,
//                 decoration: BoxDecoration(
//                   borderRadius: AppBorderRadius.BORDER_RADIUS_8,
//                   border: Border.all(
//                     color: state.selected == SelectedAccountType.custommer
//                         ? Color(0xff12CCB7)
//                         : Color(0xffB8B8B8),
//                   ),
//                 ),
//                 image: Assets.images.userProfile.customerBag,
//                 text: "Customer",
//                 subText: "If you are a buyer and looking for service.",
//               ),
//               const Gap(25),
//               AccountTypeWidget(
//                 selected: state.selected == SelectedAccountType.professional,
//                 type: SelectedAccountType.professional,
//                 decoration: BoxDecoration(
//                   borderRadius: AppBorderRadius.BORDER_RADIUS_8,
//                   border: Border.all(
//                     color: state.selected == SelectedAccountType.professional
//                         ? Color(0xff12CCB7)
//                         : Color(0xffB8B8B8),
//                   ),
//                 ),
//                 image: Assets.images.userProfile.professionalHand,
//                 text: "Professional Service Provider",
//                 subText: "If you are a service provider.",
//               ),
//             ],
//           ).padding(
//             EdgeInsets.symmetric(horizontal: 20, vertical: 0),
//           );
//         }),
//         Spacer(),
//         BlocBuilder<AccountTypeCubit, AccountTypeState>(
//             builder: (context, state) {
//           return ButtonWidget(
//             borderRadius: 31,
//             color: state.selected == null
//                 ? Color.fromARGB(255, 181, 242, 235)
//                 : Color(0xff12CCB7),
//             label: "Next",
//             onTap: () {
//               if (state.selected == null) {
//                 return null;
//               } else if (state.selected == SelectedAccountType.custommer) {
//                 navigationService.replaceAll(
//                     name: Routes.CUSTOMERDETAILSSCREEN);
//               } else if (state.selected == SelectedAccountType.professional) {
//                 navigationService.replaceAll(
//                     name: Routes.PROFESSIONALDETAILSSCREEN);
//               }
//             },
//           ).padding(
//             EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
//           );
//         }),
//       ],
//     );
//   }
// }
