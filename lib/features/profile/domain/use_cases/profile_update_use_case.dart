import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/profile/domain/entities/profile_entity.dart';
import 'package:soor_app/features/profile/domain/repository/profile_repo.dart';

import '../../../../core/error/failure.dart';

@injectable
class ProfileUpdateUseCase {
  ProfileRepo profileRepo;

  ProfileUpdateUseCase({required this.profileRepo});

  Future<Either<Failure, ProfileEntity>> call({
    required String name,
    required String email,
    required String phone,
     String? password,
     String? passwordConfirmation,
  }) async {
    return await profileRepo.updateProfileData(
      name: name,
      email: email,
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }
}
