import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/account_type/account_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class AccountTypeWidget extends StatelessWidget {
  final String image;
  final String text;
  final SelectedAccountType type;
  final bool selected;
  final VoidCallback? onSelected;
  final Decoration? decoration;
  final Color imageColor;

  const AccountTypeWidget({
    super.key,
    required this.type,
    required this.image,
    required this.imageColor,
    this.onSelected,
    required this.selected,
    required this.text,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<AccountTypeCubit>().selectedType(type);
        onSelected?.call();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 12.0),
        decoration: decoration,
        width: double.infinity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ImageView(
              image,
              color: imageColor,
              height: context.height * 0.03,
            ),
            const Gap(10),
            Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 15,
                    color: selected
                        ? PrimaryColors.whiteColor
                        : PrimaryColors.darkGreenColor,
                  ),
            )
          ],
        ),
      ),
    );
  }
}
