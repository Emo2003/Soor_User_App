import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/helper/validators.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_auth_row.dart';
import 'package:soor_app/core/widgets/custom_btn.dart';
import 'package:soor_app/core/widgets/custom_loading_dialog.dart';
import 'package:soor_app/core/widgets/custom_snack_bar_error.dart';
import 'package:soor_app/core/widgets/custom_success_snack_bar.dart';
import 'package:soor_app/features/auth/login/presentation/view/widget/custom_app_bar.dart';
import 'package:soor_app/features/auth/login/presentation/view/widget/login_fields.dart';
import 'package:soor_app/features/auth/login/presentation/view/widget/login_header.dart';
import 'package:soor_app/features/auth/login/presentation/view_model/login_cubit.dart';
import 'package:soor_app/features/auth/login/presentation/view_model/login_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55.h),
        child: CustomAppBar(),
      ),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            CustomLoadingDialog.show(context);
          } else if (state is LoginFailure) {
            CustomLoadingDialog.hide(context);
            CustomSnackBarError.show(context, message: state.errorMessage);
          } else if (state is LoginSuccess) {
            CustomLoadingDialog.hide(context);
            CustomSuccessSnackBar.show(
              context,
              message:
                  "Login successful, welcome back! ${state.userEntity.userName}",
            );
            context.go(RoutesName.layout);
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          LoginHeader(),
                          24.verticalSpace,
                          LoginFields(
                            passwordValidator: Validators.validatePassword,
                            phoneValidator: Validators.validateMobile,
                            phoneController: context
                                .read<LoginCubit>()
                                .phoneController,
                            passwordController: context
                                .read<LoginCubit>()
                                .passwordController,
                          ),
                          30.verticalSpace,
                          GestureDetector(
                              onTap: () {
                                context.push(RoutesName.forgetPassword);
                              },
                              child: Text(
                                "Forget Password?".tr(),
                                style: StyleManager.yellowText,
                              ),

                          ),
                          20.verticalSpace,
                          CustomBtn(
                            text: "Login".tr(),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<LoginCubit>().login();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                CustomAuthRow(
                  text1: "Don't have an account?".tr(),
                  text2: "Sign Up".tr(),
                  onPressed: () {
                    context.push(RoutesName.signUp);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
