import 'package:soor_app/features/auth/forget_password/domain/entities/forget_pass_entity.dart';
import 'package:soor_app/features/auth/login/domain/entities/user_entity.dart';

sealed class ForgetPasswordState {}

class ForgetPasswordInitial extends ForgetPasswordState {}

//forget pass states
class ForgetPasswordLoading extends ForgetPasswordState {}

class ForgetPasswordSuccess extends ForgetPasswordState {
  final ForgetPassEntity forgetPassEntity;

  ForgetPasswordSuccess(this.forgetPassEntity);
}

class ForgetPasswordError extends ForgetPasswordState {
  final String message;

  ForgetPasswordError(this.message);
}

//resend verify code states
class ResendVerifyCodeLoading extends ForgetPasswordState {}

class ResendVerifyCodeSuccess extends ForgetPasswordState {
  final UserEntity user;

  ResendVerifyCodeSuccess(this.user);
}

class ResendVerifyCodeError extends ForgetPasswordState {
  final String message;

  ResendVerifyCodeError(this.message);
}

//verify code states
class VerifyCodeLoading extends ForgetPasswordState {}

class VerifyCodeSuccess extends ForgetPasswordState {
  final UserEntity user;

  VerifyCodeSuccess(this.user);
}

class VerifyCodeError extends ForgetPasswordState {
  final String message;

  VerifyCodeError(this.message);
}

//reset password states
class ResetPasswordLoading extends ForgetPasswordState {}

class ResetPasswordSuccess extends ForgetPasswordState {
  final UserEntity user;

  ResetPasswordSuccess(this.user);
}

class ResetPasswordError extends ForgetPasswordState {
  final String message;

  ResetPasswordError(this.message);
}
