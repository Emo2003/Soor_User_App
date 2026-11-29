import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/register/domain/repository/register_repo.dart';

import '../../../login/domain/entities/auth_entity.dart';

@injectable
class RegisterUseCase {
  RegisterRepo registerRepo;

  RegisterUseCase({required this.registerRepo});

  Future<Either<Failure, AuthEntity>> call({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String oneSignalId,
    required String confirmPassword,
    required String userType,
    required int termAccepted,
  }) async {
    return await registerRepo.register(
      name: name,
      phone: phone,
      email: email,
      password: password,
      oneSignalId: oneSignalId,
      confirmPassword: confirmPassword,
      userType: userType,
      termAccepted: termAccepted,
    );
  }
}
