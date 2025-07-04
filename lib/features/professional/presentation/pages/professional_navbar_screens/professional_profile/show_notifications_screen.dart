import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_cubit.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ShowNotificationsScreen extends StatefulWidget {
  const ShowNotificationsScreen({super.key});

  @override
  State<ShowNotificationsScreen> createState() =>
      _ShowNotificationsScreenState();
}

class _ShowNotificationsScreenState extends State<ShowNotificationsScreen> {
  @override
  void initState() {
    final userId = "685906991d26d5bd7157c34f";
    context.read<ShowNotificationsCubit>().showNotifications(userId: userId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BlocConsumer<ShowNotificationsCubit, ShowNotificationsState>(
              listener: (context, state) {
                if (state is ShowNotificationsFailure) {
                  toast(state.error);
                  print(state.error);
                }
              },
              builder: (context, state) {
                if (state is ShowNotificationsLoading) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: PrimaryColors.darkGreenColor,
                    ),
                  );
                }
                if (state is ShowNotificationsSuccess) {
                  final notifications = state.notifications;

                  return Expanded(
                    child: ListView.builder(
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            decoration:
                                BoxDecoration(color: PrimaryColors.lightGray),
                            child: Column(
                              children: [
                                Text(
                                  notifications[index].title,
                                  style: TextStyle(color: Colors.black),
                                ),
                                Text(
                                  DateFormat('MMM d, yyyy • hh:mm a')
                                      .format(notifications[index].timestamp),
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
