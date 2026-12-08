import 'package:dartz/dartz.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepo {
  Future<Either<Failure, ProfileEntity>> getProfileData();

  Future<Either<Failure, ProfileEntity>> updateProfileData({
    required String name,
    required String email,
    required String phone,
     String? password,
     String? passwordConfirmation,
  });
}
