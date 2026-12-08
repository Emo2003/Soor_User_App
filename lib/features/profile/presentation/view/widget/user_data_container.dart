import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/features/profile/domain/entities/profile_data_entity.dart';

import '../../../../../core/const/assets_manager.dart';
import '../../../../../core/themes/color_manager.dart';
import '../../../../../core/themes/style_manager.dart';

class UserDataContainer extends StatelessWidget {
  final ProfileDataEntity? profileData;

  const UserDataContainer({super.key,required this.profileData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.sp),
      decoration: BoxDecoration(
        color: ColorManager.darkBlue,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        spacing: 15.w,
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorManager.babyBlue,
              shape: BoxShape.circle,
            ),
            child: profileData?.userImg != null
                ? Image.network(
              profileData!.userImg!,
              width: 40.w,
              height: 40.h,
              fit: BoxFit.cover,
            )
                : Image.asset(
              AssetsManager.person,
              width: 40.w,
              height: 40.h,
            ),
          ),
          Expanded(
            child: Column(
              spacing: 3.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profileData?.userName ?? "User Name",
                  style: StyleManager.whiteText.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  profileData?.userPhone ?? "+966500000000",
                  style: StyleManager.hintText,
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              context.push(RoutesName.account);
            },
            child: Image.asset(AssetsManager.edit),
          ),
        ],
      ),
    );
  }
}
