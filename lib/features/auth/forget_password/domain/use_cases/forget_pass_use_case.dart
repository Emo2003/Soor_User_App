import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/forget_password/domain/repository/forget_pass_repo.dart';

import '../../../../../core/error/failure.dart';
import '../entities/forget_pass_entity.dart';

@injectable
class ForgetPassUseCase {
  ForgetPassRepo forgetPassRepo;

  ForgetPassUseCase({required this.forgetPassRepo});

  Future<Either<Failure, ForgetPassEntity>> call({
    required String phone,
  }) async {
    return await forgetPassRepo.forgetPassword(phone: phone);
  }
}
