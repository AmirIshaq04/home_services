import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/account_type/account_type.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class AccountTypeWidget extends StatelessWidget {
  final String image;
  final String text;
  final String subText;
  final SelectedAccountType type;
  final bool selected;
  final Decoration? decoration;
  const AccountTypeWidget(
      {super.key,
      required this.type,
      required this.image,
      required this.selected,
      required this.text,
      required this.subText,
      this.decoration});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<AccountTypeCubit>().selectedType(type);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.width * 0.030,
          vertical: context.height * 0.02,
        ),
        decoration: decoration,
        width: double.infinity,
        child: Row(
          children: [
            ImageView(
              image,
              height: context.height * 0.05,
            ),
            Gap(10),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 18,
                        color: Color(0xff2A2A2A),
                      ),
                ),
                const Gap(10),
                Text(
                  subText,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Color(0xffB8B8B8),
                        fontSize: 12,
                      ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
