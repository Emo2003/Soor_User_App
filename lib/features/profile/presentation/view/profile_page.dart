import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/const/assets_manager.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';

import 'package:soor_app/features/profile/presentation/view/widget/user_data_container.dart';
import 'package:soor_app/features/profile/presentation/view/widget/user_service_container.dart';
import 'package:soor_app/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:soor_app/features/profile/presentation/view_model/profile_state.dart';

import '../../../../core/const/dummy_data.dart';
import '../../../../core/themes/color_manager.dart';
import '../../../../core/widgets/custom_layout_app_bar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomLayoutAppBar(title: "More"),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15.sp),
          child: Column(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileDataLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.secondary,
                      ),
                    );
                  } else if (state is ProfileDataError) {
                    return Scaffold(
                      body: Center(
                        child: Text(
                          state.errorMessage,
                          textAlign: TextAlign.center,
                          style: StyleManager.whiteText.copyWith(
                            color: ColorManager.red,
                          ),
                        ),
                      ),
                    );
                  } else if (state is ProfileDataSuccess) {
                    final profileData = state.profile.profileData;

                    return UserDataContainer(profileData: profileData);
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
              30.verticalSpace,
              UserServiceContainer(
                title: "change_language",
                iconPath: AssetsManager.language,
                isLanguageChangeEnabled: true,
                onTap: () => DummyData.changeLanguage(context: context),
              ),
              10.verticalSpace,
              UserServiceContainer(
                title: "chats",
                iconPath: AssetsManager.message,
                onTap: () {
                  context.push(RoutesName.chats);
                },
              ),
              10.verticalSpace,
              UserServiceContainer(
                title: "terms_and_conditions",
                iconPath: AssetsManager.annotation,
                onTap: () {
                  context.push(RoutesName.policy);
                },
              ),
              10.verticalSpace,
              UserServiceContainer(
                title: "logout",
                iconPath: AssetsManager.logout,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
