// import 'dart:io';

// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/core/routes/routes_service.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:beatask_flutter/core/utils/extensions.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
// import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
// import 'package:beatask_flutter/features/widgets/profile_details_widget.dart';
// import 'package:beatask_flutter/features/widgets/profile_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:gap/gap.dart';

// class CustomerDetailsScreen extends StatefulWidget {
//   const CustomerDetailsScreen({super.key});

//   @override
//   State<CustomerDetailsScreen> createState() => _CustomerDetailsScreenState();
// }

// class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController firsNameController = TextEditingController();
//   final TextEditingController secondNameController = TextEditingController();
//   final TextEditingController emailAddressController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController homeAddressController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   @override
//   void initState() {
//     super.initState();
//     _addListeners();
//   }

//   void _addListeners() {
//     void validate() {
//       final authCubit = context.read<AuthCubit>();
//       final profileImage = authCubit.state.profilePicture;
//       authCubit.validateFormFields(
//         profileImage: profileImage,
//         email: emailAddressController.text,
//         firstName: firsNameController.text,
//         lastName: secondNameController.text,
//         phone: phoneController.text,
//         password: passwordController.text,
//         address: homeAddressController.text,
//         description: descriptionController.text,
//       );
//     }

//     firsNameController.addListener(validate);
//     secondNameController.addListener(validate);
//     emailAddressController.addListener(validate);
//     phoneController.addListener(validate);
//     passwordController.addListener(validate);
//     homeAddressController.addListener(validate);
//     descriptionController.addListener(validate);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: CustomAppBar(
//         leadingIcon: Icons.chevron_left,
//         onTap: () {
//           navigationService.to(name: Routes.ONBOARDING);
//         },
//         leadingIconColor: Color(0xffB8B8B8),
//         leadingText: "Back",
//         leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
//               fontSize: 16,
//               color: Color(0xffB8B8B8),
//             ),
//         text: "Create Account",
//         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//               fontSize: 18,
//               color: Color(0xff181818),
//             ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _profileHeader(context),
//             const Gap(60),
//             BlocBuilder<AuthCubit, AuthCubitState>(builder: (context, state) {
//               return ProfileDetailsWidget(
//                 buttonColor: state.profilePicture != null && state.isFormValid
//                     ? PrimaryColors.darkGreenColor
//                     : PrimaryColors.disableButtonColor,
//                 formKey: _formKey,
//                 firstNameController: firsNameController,
//                 secondNameController: secondNameController,
//                 emailController: emailAddressController,
//                 phoneController: phoneController,
//                 passwordController: passwordController,
//                 addressController: homeAddressController,
//                 descriptionController: descriptionController,
//                 descriptionText: "Home Address",
//                 twoFactorvalue: state.twoFactorAuth,
//                 twoFactorOnChanged: (value) {
//                   context.read<AuthCubit>().onTwoFactorAuth(value ?? false);
//                 },
//                 termsvalue: state.agreedToTerms,
//                 termsOnChanged: (value) {
//                   context.read<AuthCubit>().onAgreedToTerms(value ?? false);
//                 },
//                 onTap: () {
//                   final profile =
//                       context.read<AuthCubit>().state.profilePicture;
//                   if (profile == null) {
//                     context.read<AuthCubit>().toggleImageError(true);
//                     return;
//                   } else {
//                     context.read<AuthCubit>().toggleImageError(false);
//                   }
//                   if (_formKey.currentState?.validate() ?? false) {
//                     if (!state.agreedToTerms) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text('Please accept terms and conditions'),
//                         ),
//                       );
//                       return;
//                     }

//                     if (!state.twoFactorAuth) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content:
//                               Text('Please enable two-factor authentication'),
//                         ),
//                       );
//                       return;
//                     }
//                     final accountType =
//                         context.read<AccountTypeCubit>().state.selected;

//                     final email = emailAddressController.text.trim();
//                     final firstName = firsNameController.text.trim();
//                     final secondName = secondNameController.text.trim();
//                     final phone = phoneController.text.trim();
//                     final password = passwordController.text.trim();
//                     final homeAddress = homeAddressController.text.trim();
//                     final description = descriptionController.text.trim();
//                     final profileImage = state.profilePicture;

//                     context.read<AuthCubit>().register(
//                           email: email,
//                           password: password,
//                           firstName: firstName,
//                           lastName: secondName,
//                           phone: phone,
//                           description: description,
//                           profileImage: profileImage,
//                           accountType: accountType,
//                           homeAddress: homeAddress,
//                         );
//                   }
//                 },
//               );
//             })
//           ],
//         ).padding(
//           EdgeInsets.symmetric(horizontal: 17, vertical: 0),
//         ),
//       ),
//     );
//   }

//   Widget _profileHeader(BuildContext context) {
//     return BlocBuilder<AuthCubit, AuthCubitState>(
//       builder: (context, state) {
//         return Column(
//           children: [
//             const Gap(15),
//             GestureDetector(
//               onTap: () {
//                 context.read<AuthCubit>().pickProfile();
//               },
//               child: state.profilePicture != null
//                   ? CircleAvatar(
//                       radius: 50,
//                       backgroundColor: const Color(0xffEDEDED),
//                       backgroundImage: FileImage(
//                         File(state.profilePicture!.path),
//                       ),
//                     )
//                   : ProfileWidget().center(),
//             ),
//             const Gap(10),
//             Text(
//               "Add a profile picture",
//               style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                     fontSize: 18,
//                     color: Color(0xff2A2A2A),
//                   ),
//             ),
//             if (state.showImageError)
//               Padding(
//                 padding: EdgeInsets.only(top: 6),
//                 child: Text(
//                   "Profile picture is required.",
//                   style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                         fontSize: 12,
//                         color: PrimaryColors.unsuccessfulTextColor,
//                       ),
//                 ),
//               ),
//           ],
//         );
//       },
//     );
//   }
// }

import 'dart:io';

import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/profile_details_widget.dart';
import 'package:beatask_flutter/features/widgets/profile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class CustomerDetailsScreen extends StatefulWidget {
  const CustomerDetailsScreen({super.key});

  @override
  State<CustomerDetailsScreen> createState() => _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController firsNameController = TextEditingController();
  final TextEditingController secondNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController homeAddressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _addListeners();
  }

  @override
  void dispose() {
    firsNameController.dispose();
    secondNameController.dispose();
    emailAddressController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    homeAddressController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _addListeners() {
    void validate() {
      final authCubit = context.read<AuthCubit>();
      authCubit.validateFormFields(
        email: emailAddressController.text,
        firstName: firsNameController.text,
        lastName: secondNameController.text,
        phone: phoneController.text,
        password: passwordController.text,
        address: homeAddressController.text,
        description: descriptionController.text,
        profileImage: authCubit.state.profilePicture,
        agreedToTerms: authCubit.state.agreedToTerms,
        twoFactorAuth: authCubit.state.twoFactorAuth,
      );
    }

    firsNameController.addListener(validate);
    secondNameController.addListener(validate);
    emailAddressController.addListener(validate);
    phoneController.addListener(validate);
    passwordController.addListener(validate);
    homeAddressController.addListener(validate);
    descriptionController.addListener(validate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {
          navigationService.to(name: Routes.ONBOARDING);
        },
        leadingIconColor: const Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: const Color(0xffB8B8B8),
            ),
        text: "Create Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: const Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _profileHeader(context),
            const Gap(60),
            BlocBuilder<AuthCubit, AuthCubitState>(
              builder: (context, state) {
                return ProfileDetailsWidget(
                  buttonColor: state.isFormValid
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.disableButtonColor,
                  formKey: _formKey,
                  firstNameController: firsNameController,
                  secondNameController: secondNameController,
                  emailController: emailAddressController,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  addressController: homeAddressController,
                  descriptionController: descriptionController,
                  descriptionText: "Home Address",
                  twoFactorvalue: state.twoFactorAuth,
                  twoFactorOnChanged: (value) {
                    context.read<AuthCubit>().onTwoFactorAuth(value ?? false);
                  },
                  termsvalue: state.agreedToTerms,
                  termsOnChanged: (value) {
                    context.read<AuthCubit>().onAgreedToTerms(value ?? false);
                  },
                  onTap: () {
                    _submitForm(context);
                  },
                );
              },
            )
          ],
        ).padding(
          const EdgeInsets.symmetric(horizontal: 17, vertical: 0),
        ),
      ),
    );
  }

  void _submitForm(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final state = authCubit.state;
    final profile = state.profilePicture;

    if (profile == null) {
      authCubit.toggleImageError(true);
      return;
    } else {
      authCubit.toggleImageError(false);
    }

    if (_formKey.currentState?.validate() ?? false) {
      if (!state.agreedToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please accept terms and conditions'),
          ),
        );
        return;
      }

      if (!state.twoFactorAuth) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enable two-factor authentication'),
          ),
        );
        return;
      }

      final accountType = context.read<AccountTypeCubit>().state.selected;
      print("role is $accountType");

      authCubit.register(
        email: emailAddressController.text.trim(),
        password: passwordController.text.trim(),
        firstName: firsNameController.text.trim(),
        lastName: secondNameController.text.trim(),
        phone: phoneController.text.trim(),
        description: descriptionController.text.trim(),
        profileImage: state.profilePicture,
        accountType: accountType,
        homeAddress: homeAddressController.text.trim(),
      );
    }
  }

  Widget _profileHeader(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthCubitState>(
      builder: (context, state) {
        return Column(
          children: [
            const Gap(15),
            GestureDetector(
              onTap: () {
                context.read<AuthCubit>().pickProfile();
              },
              child: state.profilePicture != null
                  ? CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xffEDEDED),
                      backgroundImage: FileImage(
                        File(state.profilePicture!.path),
                      ),
                    )
                  : const ProfileWidget().center(),
            ),
            const Gap(10),
            Text(
              "Add a profile picture",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 18,
                    color: const Color(0xff2A2A2A),
                  ),
            ),
            if (state.showImageError)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  "Profile picture is required.",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: PrimaryColors.unsuccessfulTextColor,
                      ),
                ),
              ),
          ],
        );
      },
    );
  }
}
