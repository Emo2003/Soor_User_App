import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/widgets/custom_auth_row.dart';
import 'package:soor_app/core/widgets/custom_btn.dart';
import 'package:soor_app/core/widgets/custom_loading_dialog.dart';
import 'package:soor_app/core/widgets/custom_snack_bar_error.dart';
import 'package:soor_app/core/widgets/custom_success_snack_bar.dart';
import 'package:soor_app/features/auth/register/presentation/view/widget/accept_service_row.dart';
import 'package:soor_app/features/auth/register/presentation/view/widget/signup_fields.dart';
import 'package:soor_app/features/auth/register/presentation/view/widget/signup_header.dart';
import 'package:soor_app/features/auth/register/presentation/view_model/register_cubit.dart';
import 'package:soor_app/features/auth/register/presentation/view_model/register_state.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterLoadingState) {
            CustomLoadingDialog.show(context);
          } else if (state is RegisterErrorState) {
            CustomLoadingDialog.hide(context);

            CustomSnackBarError.show(context, message: state.message);
          } else if (state is RegisterSuccessState) {
            CustomLoadingDialog.hide(context);

            CustomSuccessSnackBar.show(
              context,
              message: 'Your Account Created Successfully'.tr(),
            );
            context.go(RoutesName.layout);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 5.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SignupHeader(),
                          20.verticalSpace,
                          SignupFields(
                            fullNameController: context
                                .read<RegisterCubit>()
                                .nameController,
                            phoneController: context
                                .read<RegisterCubit>()
                                .phoneController,
                            emailController: context
                                .read<RegisterCubit>()
                                .emailController,
                            passwordController: context
                                .read<RegisterCubit>()
                                .passwordController,
                            confirmPasswordController: context
                                .read<RegisterCubit>()
                                .confirmPasswordController,
                          ),
                          15.verticalSpace,
                          AcceptServiceRow(),
                          15.verticalSpace,
                          CustomBtn(
                            text: "Sign Up".tr(),
                            onPressed: () {
                              if (!_formKey.currentState!.validate()) return;

                              if (!context.read<RegisterCubit>().termAccepted) {
                                CustomSnackBarError.show(
                                  context,
                                  message: 'Please accept terms and conditions'
                                      .tr(),
                                );
                                return;
                              }

                              context.read<RegisterCubit>().register();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  10.verticalSpace,
                  CustomAuthRow(
                    text1: "Already have account?".tr(),
                    text2: "Login".tr(),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
