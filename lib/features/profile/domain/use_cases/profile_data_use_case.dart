import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failure.dart';
import '../entities/profile_entity.dart';
import '../repository/profile_repo.dart';

@injectable
class ProfileDataUseCase {
  ProfileRepo profileRepo;

  ProfileDataUseCase({required this.profileRepo});

  Future<Either<Failure, ProfileEntity>> call() async {
    return await profileRepo.getProfileData();
  }
}
