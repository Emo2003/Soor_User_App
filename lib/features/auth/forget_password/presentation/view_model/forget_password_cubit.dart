import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/forget_password/domain/use_cases/forget_pass_use_case.dart';
import 'package:soor_app/features/auth/forget_password/domain/use_cases/resend_verify_use_case.dart';
import 'package:soor_app/features/auth/forget_password/domain/use_cases/resent_pass_use_case.dart';
import 'package:soor_app/features/auth/forget_password/domain/use_cases/verify_code_use_case.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view_model/forget_password_state.dart';

import '../../controller/otp_field_controller.dart';

@injectable
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPassUseCase forgetPassUseCase;
  ResendVerifyUseCase resendVerifyUseCase;
  ResentPassUseCase resentPassUseCase;
  VerifyCodeUseCase verifyCodeUseCase;

  ForgetPasswordCubit({
    required this.verifyCodeUseCase,
    required this.resentPassUseCase,
    required this.resendVerifyUseCase,
    required this.forgetPassUseCase,
  }) : super(ForgetPasswordInitial());

  OtpController otpController = OtpController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  static ForgetPasswordCubit get(BuildContext context) {
    return BlocProvider.of<ForgetPasswordCubit>(context);
  }

  Future<void> forgetPassword() async {
    emit(ForgetPasswordLoading());
    final result = await forgetPassUseCase(phone: phoneController.text);
    result.fold(
      (failure) => emit(ForgetPasswordError(failure.message)),
      (forgetPassEntity) =>
          emit(ForgetPasswordSuccess(forgetPassEntity)),
    );
  }

  Future<void> resendVerifyCode() async {
    emit(ResendVerifyCodeLoading());
    final result = await resendVerifyUseCase(phone: phoneController.text);
    result.fold(
      (failure) => emit(ResendVerifyCodeError(failure.message)),
      (authEntity) => emit(ResendVerifyCodeSuccess(authEntity.data!.user!)),
    );
  }

  Future<void> verifyCode() async {
    emit(VerifyCodeLoading());
    final result = await verifyCodeUseCase(
      phone: phoneController.text,
      code: otpController.otp,
    );
    result.fold(
      (failure) => emit(VerifyCodeError(failure.message)),
      (authEntity) => emit(VerifyCodeSuccess(authEntity.data!.user!)),
    );
  }

  Future<void> resetPassword() async {
    emit(ResetPasswordLoading());
    final result = await resentPassUseCase(
      phone: phoneController.text,
      password: passController.text,
      passwordConfirmation: confirmPassController.text,
    );
    result.fold(
      (failure) => emit(ResetPasswordError(failure.message)),
      (authEntity) => emit(ResetPasswordSuccess(authEntity.data!.user!)),
    );
  }
}
