import 'package:dartz/dartz.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

abstract class RegisterRepo {
  Future<Either<Failure, AuthEntity>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String oneSignalId,
    required String confirmPassword,
    required String userType,
    required int termAccepted,
  });
}
