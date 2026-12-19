import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_items_entity.dart';

import '../../../../../core/const/assets_manager.dart';
import '../../../../../core/themes/color_manager.dart';
import '../../../../../core/themes/style_manager.dart';

class NotificationContainer extends StatelessWidget {
  final NotificationItemsEntity notification;
  final void Function() markAsRead;
  final bool isRead;

  const NotificationContainer({
    super.key,
    required this.notification,
    required this.markAsRead,
    this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        markAsRead();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: ColorManager.darkGray,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.mediumGray,
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(AssetsManager.soorYellow),
                ),
                if (!isRead)
                  Positioned(
                    top: 0,
                    right: 5.sp,
                    bottom: 25.sp,
                    child: Container(
                      width: 10.w,
                      height: 10.h,
                      decoration: BoxDecoration(
                        color: ColorManager.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title.tr(),
                    style: StyleManager.mediumTitle.copyWith(fontSize: 16.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  3.verticalSpace,
                  Text(
                    notification.details.tr(),
                    style: StyleManager.subtitle,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
            10.horizontalSpace,
            Column(
              children: [
                Text(
                  notification.sentAt != null
                      ? DateFormat('hh:mm a').format(
                          DateTime.tryParse("${notification.sentAt}") ??
                              DateTime.now(),
                        )
                      : DateFormat('hh:mm a').format(DateTime.now()),
                  style: StyleManager.hintText,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
