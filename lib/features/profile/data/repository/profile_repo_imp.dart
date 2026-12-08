import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/profile/data/data_source/profile_data_source.dart';
import 'package:soor_app/features/profile/domain/entities/profile_entity.dart';
import 'package:soor_app/features/profile/domain/repository/profile_repo.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImp implements ProfileRepo {
  ProfileDataSource profileDataSource;

  ProfileRepoImp(this.profileDataSource);

  @override
  Future<Either<Failure, ProfileEntity>> getProfileData() async {
    try {
      final profileData = await profileDataSource.getProfileData();
      return Right(profileData);
    } on DioException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfileData({
    required String name,
    required String email,
    required String phone,
     String? password,
     String? passwordConfirmation,
  }) async {
    try {
      final profileData = await profileDataSource.updateProfileData(
        name: name,
        email: email,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      return Right(profileData);
    } on DioException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
