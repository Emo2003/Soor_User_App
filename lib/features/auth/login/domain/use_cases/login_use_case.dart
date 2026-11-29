import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';
import 'package:soor_app/features/auth/login/domain/repository/login_repo.dart';

@injectable
class LoginUseCase {
  LoginRepo loginRepo;
  LoginUseCase({required this.loginRepo});

  Future<Either<Failure, AuthEntity>>call({
    required String phone,
    required String password,
    required String oneSignalId,
  }) async {
    return await loginRepo.login(
      phone: phone,
      password: password,
      oneSignalId: oneSignalId,
    );
  }
}