import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/const/assets_manager.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_loading_dialog.dart';
import 'package:soor_app/core/widgets/custom_second_btn.dart';
import 'package:soor_app/core/widgets/custom_snack_bar_error.dart';
import 'package:soor_app/core/widgets/custom_success_snack_bar.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view/widget/custom_app_bar.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view/widget/forget_pass_field.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view_model/forget_password_cubit.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view_model/forget_password_state.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomForgetAppBar(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          if (state is ForgetPasswordLoading) {
            CustomLoadingDialog.show(context);
          } else if (state is ForgetPasswordError) {
            CustomLoadingDialog.hide(context);
            CustomSnackBarError.show(context, message: state.message);
          } else if (state is ForgetPasswordSuccess) {
            CustomLoadingDialog.hide(context);
            CustomSuccessSnackBar.show(
              context,
              message: state.forgetPassEntity.message!,
              isStatus: state.forgetPassEntity.status!,
            );
            if (state.forgetPassEntity.status == true) {
              context.push(RoutesName.verifyUser);
            }
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Center(
                child: Column(
                  children: [
                    Image.asset(
                      AssetsManager.logo,
                      fit: BoxFit.cover,
                      width: 120.w,
                    ),
                    20.verticalSpace,
                    Text(
                      "Are you forget password ?".tr(),
                      style: StyleManager.title,
                    ),
                    24.verticalSpace,
                    ForgetPassField(
                      controller: context
                          .read<ForgetPasswordCubit>()
                          .phoneController,
                    ),
                    30.verticalSpace,
                    CustomSecondBtn(
                      onPressed: () {
                        context.read<ForgetPasswordCubit>().forgetPassword();
                      },
                      text: "Send".tr(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
