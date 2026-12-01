import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

import '../../../../../core/error/failure.dart';
import '../repository/forget_pass_repo.dart';

@injectable
class ResentPassUseCase {
  ForgetPassRepo forgetPassRepo;

  ResentPassUseCase({required this.forgetPassRepo});

  Future<Either<Failure, AuthEntity>> call({
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    return await forgetPassRepo.resetPassword(
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }
}
