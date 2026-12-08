import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:soor_app/core/helper/validators.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_loading_dialog.dart';
import 'package:soor_app/core/widgets/custom_snack_bar_error.dart';
import 'package:soor_app/core/widgets/custom_success_snack_bar.dart';
import 'package:soor_app/core/widgets/custom_text_field.dart';
import 'package:soor_app/features/confirm_location/widget/custom_app_bar.dart';
import 'package:soor_app/features/profile/presentation/view_model/profile_state.dart';

import '../view_model/profile_cubit.dart';

class UserEditPage extends StatefulWidget {
  const UserEditPage({super.key});

  @override
  State<UserEditPage> createState() => _UserEditPageState();
}

class _UserEditPageState extends State<UserEditPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late ProfileCubit profileCubit;

  @override
  void initState() {
    super.initState();

    profileCubit = context.read<ProfileCubit>();

    final profile = profileCubit.profileData?.profileData;

    if (profile != null) {
      profileCubit.phoneController.text = profile.userPhone ?? '';
      profileCubit.emailController.text = profile.userEmail ?? '';
      profileCubit.nameController.text = profile.userName ?? '';
    }
  }

  Future<void> updateProfile() async {
    if (!formKey.currentState!.validate()) return;
    await profileCubit.updateProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomAppBar(
          title: 'Account',
          onBackPressed: () => context.pop(),
        ),
      ),
      body: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdateLoading) {
            CustomLoadingDialog.show(context);
          }
          if (state is ProfileUpdateSuccess) {
            CustomLoadingDialog.hide(context);
            CustomSuccessSnackBar.show(
              isStatus: state.profile.status!,
              context,
              message: 'Profile updated successfully',
            );
            context.pop();
          } else if (state is ProfileUpdateError) {
            CustomLoadingDialog.hide(context);
            CustomSnackBarError.show(context, message: state.errorMessage);
          }
        },
        child: Padding(
          padding: EdgeInsets.all(15.sp),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10.h,
              children: [
                Text('Phone Number'.tr(), style: StyleManager.whiteText),
                CustomTextField(
                  onEditComplete: updateProfile,
                  isEditable: true,
                  hintText: '',
                  validator: Validators.validateMobile,
                  controller: profileCubit.phoneController,
                ),

                Text('Email'.tr(), style: StyleManager.whiteText),
                CustomTextField(
                  onEditComplete: updateProfile,
                  isEditable: true,
                  hintText: '',
                  validator: Validators.validateEmail,
                  controller: profileCubit.emailController,
                ),

                Text('Full Name'.tr(), style: StyleManager.whiteText),
                CustomTextField(
                  onEditComplete: updateProfile,
                  isEditable: true,
                  hintText: '',
                  validator: Validators.validateName,
                  controller: profileCubit.nameController,
                ),

                Text('Password'.tr(), style: StyleManager.whiteText),
                CustomTextField(
                  onEditComplete: updateProfile,
                  isEditable: true,
                  hintText: 'Enter new password',
                  validator: null,
                  controller: profileCubit.passwordController,
                ),

                Text('Confirm Password'.tr(), style: StyleManager.whiteText),
                CustomTextField(
                  onEditComplete: updateProfile,
                  isEditable: true,
                  hintText: 'Confirm new password',
                  validator: null,
                  controller: profileCubit.passwordConfirmationController,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
