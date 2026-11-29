import 'package:dartz/dartz.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

import '../../../../../core/error/failure.dart';

abstract class LoginRepo {
  Future<Either<Failure, AuthEntity>> login({
    required String phone,
    required String password,
    required String oneSignalId,
  });
}
