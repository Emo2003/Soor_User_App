import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/login/data/data_source/login_data_source.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';
import 'package:soor_app/features/auth/login/domain/repository/login_repo.dart';

import '../../../../../core/services/storage_services.dart';

@Injectable(as: LoginRepo)
class LoginRepoImp implements LoginRepo {
  final LoginDataSource loginDataSource;

  LoginRepoImp({required this.loginDataSource});

  @override
  Future<Either<Failure, AuthEntity>> login({
    required String phone,
    required String password,
    required String oneSignalId,
  }) async {
    try {
      final loginModel = await loginDataSource.login(
        phone: phone,
        password: password,
        oneSignalId: oneSignalId,
      );
      if (loginModel.data?.token != null) {
        await StorageService.saveToken(loginModel.data!.token!);
      }
      return Right(loginModel);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
