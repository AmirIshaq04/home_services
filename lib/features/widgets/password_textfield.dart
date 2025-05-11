import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';

class PasswordVisibilityCubit extends Cubit<bool> {
  PasswordVisibilityCubit() : super(false);

  void toggle() => emit(!state);
}

class PasswordTextField extends StatelessWidget {
  final String hint;
  final IconData? icon;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final TextEditingController? controller;

  const PasswordTextField({
    super.key,
    required this.hint,
    this.icon,
    this.autovalidateMode,
    this.validator,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PasswordVisibilityCubit(),
      child: BlocBuilder<PasswordVisibilityCubit, bool>(
        builder: (context, isVisible) {
          return TextFieldWidget(
            validator: validator,
            autovalidateMode: autovalidateMode,
            controller: controller,
            isObsecure: !isVisible,
            hint: hint,
            icon: icon,
            postfixIcon: IconButton(
              onPressed: () => context.read<PasswordVisibilityCubit>().toggle(),
              icon: Icon(
                isVisible ? Icons.visibility_off : Icons.visibility,
                size: 20,
                color: PrimaryColors.hintTextGray,
              ),
            ),
          );
        },
      ),
    );
  }
}
