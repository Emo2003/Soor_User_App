import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';
import 'package:soor_app/features/auth/register/data/data_source/register_data_source.dart';
import 'package:soor_app/features/auth/register/domain/repository/register_repo.dart';

import '../../../../../core/services/storage_services.dart';

@Injectable(as: RegisterRepo)
class RegisterRepoImp implements RegisterRepo {
  RegisterDataSource registerDataSource;

  RegisterRepoImp({required this.registerDataSource});

  @override
  Future<Either<Failure, AuthEntity>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String oneSignalId,
    required String confirmPassword,
    required String userType,
    required int termAccepted,
  }) async {
    try {
      final result = await registerDataSource.register(
        name: name,
        phone: phone,
        email: email,
        password: password,
        oneSignalId: oneSignalId,
        confirmPassword: confirmPassword,
        userType: userType,
        termAccepted: termAccepted,
      );
      if (result.data?.token != null) {
        await StorageService.saveToken(result.data!.token!);
      }
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
