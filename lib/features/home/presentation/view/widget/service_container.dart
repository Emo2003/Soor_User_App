import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soor_app/features/services/domain/entities/service_entity.dart';

import '../../../../../core/const/assets_manager.dart';
import '../../../../../core/themes/color_manager.dart';
import '../../../../../core/themes/style_manager.dart';

class ServiceContainer extends StatelessWidget {
  final ServiceEntity service;
  final String? iconPath;
  final bool isEvents;

  const ServiceContainer({
    super.key,
    required this.service,
    required this.iconPath,
    this.isEvents = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      width: 95.w,
      height: 95.w,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isEvents ? ColorManager.babyBlue : ColorManager.yellow,
            (isEvents ? ColorManager.darkBlue : ColorManager.brown).withAlpha(
              200,
            ),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        // color: ColorManager.secondary,
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              isEvents
                  ? AssetsManager.doubleUser
                  : iconPath ?? AssetsManager.person,
            ),
            2.verticalSpace,
            Text(
              service.nameEn ?? "",
              maxLines: 2,
              textAlign: TextAlign.center,
              style: StyleManager.whiteText.copyWith(
                fontSize: 15.sp,
                decorationStyle: TextDecorationStyle.dotted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
