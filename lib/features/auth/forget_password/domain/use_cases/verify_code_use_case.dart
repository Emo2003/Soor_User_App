import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/forget_password/domain/repository/forget_pass_repo.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

import '../../../../../core/error/failure.dart';

@injectable
class VerifyCodeUseCase {
  ForgetPassRepo forgetPassRepo;

  VerifyCodeUseCase({required this.forgetPassRepo});

  Future<Either<Failure, AuthEntity>> call({
    required String phone,
    required String code,
  }) async {
    return await forgetPassRepo.verifyCode(phone: phone, code: code);
  }
}
