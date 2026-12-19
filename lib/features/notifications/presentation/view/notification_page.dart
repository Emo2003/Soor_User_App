import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/features/notifications/presentation/view/widget/notification_container.dart';
import 'package:soor_app/features/notifications/presentation/view_model/notification_cubit.dart';
import 'package:soor_app/features/notifications/presentation/view_model/notification_state.dart';

import '../../../../core/services/storage_services.dart';
import '../../../../core/themes/color_manager.dart';
import '../../../confirm_location/widget/custom_app_bar.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  Set<String> locallyReadIds = {};

  @override
  void initState() {
    super.initState();
    loadReadNotifications();
  }

  Future<void> loadReadNotifications() async {
    final ids = await StorageService.getReadNotifications();

    if (!mounted) return;

    setState(() {
      locallyReadIds = ids;
    });
  }

  Future<void> markAsRead(String id) async {
    locallyReadIds.add(id);

    await StorageService.saveReadNotifications(locallyReadIds);

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomAppBar(
          title: "notifications",
          isExit: true,
          onBackPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          if (state is NotificationsLoading) {
            return Center(
              child: CircularProgressIndicator(color: ColorManager.secondary),
            );
          }
          if (state is NotificationsFailure) {
            return Center(
              child: Text(state.errorMessage, style: StyleManager.whiteText),
            );
          }
          if (state is NotificationsSuccess) {
            final notifications = state.notifications;
            return Padding(
              padding: EdgeInsets.all(10.sp),
              child: ListView.separated(
                itemCount: notifications.length,
                separatorBuilder: (context, index) => 15.verticalSpace,
                itemBuilder: (context, index) {
                  final notification = notifications[index];

                  final isRead =
                      notification.isRead ||
                      locallyReadIds.contains(notification.id.toString());

                  return NotificationContainer(
                    notification: notification,
                    isRead: isRead,
                    markAsRead: () {
                      if (!isRead) {
                        markAsRead(notification.id.toString());
                      }
                    },
                  );
                },
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
