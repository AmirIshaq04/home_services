import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (_, i) {
        return ChatItem(index: i);
      },
    );
  }
}

class ChatItem extends StatelessWidget {
  final int index;
  const ChatItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Row(
          children: [
            ImageView(
              Assets.images.messages.messagerProfile.path,
              height: context.height * 0.06,
            ),
            const Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Ronnie Jason",
                            style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 15,
                                color: PrimaryColors.greyBlackColor),
                            maxLines: 1,
                            overflow: TextOverflow.fade,
                          ),
                          const Gap(15),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: PrimaryColors.darkGreenColor,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5.0, vertical: 5.0),
                              child: Text(
                                "2",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: PrimaryColors.charcoalGray,
                                      fontSize: 12,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.more_vert,
                            size: 18,
                            color: PrimaryColors.darkBlack,
                          )
                        ],
                      )
                    ],
                  ),
                  const Gap(2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "I am available for your order.",
                            style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 13,
                                color: PrimaryColors.greyBlackColor),
                            maxLines: 1,
                            overflow: TextOverflow.fade,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "1m",
                            style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 12,
                                color: PrimaryColors.servicesHomeColor),
                            maxLines: 1,
                            overflow: TextOverflow.fade,
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            )
          ],
        ).onTap(
          onTap: () => navigationService.to(name: Routes.MESSAGE),
        ),
        const Gap(13),
        Divider(
          color: PrimaryColors.lightGray,
        ),
      ],
    ).padding(
      const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 21.0,
      ),
    );
  }
}
