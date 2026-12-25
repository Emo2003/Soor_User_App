import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_app/core/const/assets_manager.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/features/notifications/presentation/view_model/notification_cubit.dart';
import 'package:soor_app/features/notifications/presentation/view_model/notification_state.dart';

import '../../../../../core/services/storage_services.dart';

class CustomHomeAppBar extends StatefulWidget {
  final VoidCallback onTap;

  const CustomHomeAppBar({
    super.key,
    required this.onTap,
  });

  @override
  State<CustomHomeAppBar> createState() => _CustomHomeAppBarState();
}

class _CustomHomeAppBarState extends State<CustomHomeAppBar> {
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

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Image.asset(
        AssetsManager.logo,
        width: 100.w,
        fit: BoxFit.fill,
      ),
      backgroundColor: ColorManager.background,
      actions: [
        BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            bool hasUnreadNotifications = false;

            if (state is NotificationsSuccess) {
              hasUnreadNotifications = state.notifications.any(
                    (notification) =>
                !notification.isRead &&
                    !locallyReadIds.contains(
                      notification.id.toString(),
                    ),
              );
            }

            return GestureDetector(
              onTap: () async {
                widget.onTap();
                await loadReadNotifications();
              },
              child: Container(
                padding: EdgeInsets.all(10.sp),
                decoration: BoxDecoration(
                  color: ColorManager.darkGray,
                  borderRadius: BorderRadius.circular(25.r),
                ),
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(
                      AssetsManager.notification,
                    ),

                    if (hasUnreadNotifications)
                      Positioned(
                        top: -3,
                        right: -3,
                        child: Container(
                          width: 10.w,
                          height: 10.h,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}