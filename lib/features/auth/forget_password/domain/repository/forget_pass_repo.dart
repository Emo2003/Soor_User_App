import 'package:dartz/dartz.dart';
import 'package:soor_app/features/auth/forget_password/domain/entities/forget_pass_entity.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

import '../../../../../core/error/failure.dart';

abstract class ForgetPassRepo {
  Future<Either<Failure, ForgetPassEntity>> forgetPassword({
    required String phone,
  });

  Future<Either<Failure, AuthEntity>> resetPassword({
    required String phone,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, AuthEntity>> verifyCode({
    required String phone,
    required String code,
  });

  Future<Either<Failure, AuthEntity>> resendVerifyCode({required String phone});
}
