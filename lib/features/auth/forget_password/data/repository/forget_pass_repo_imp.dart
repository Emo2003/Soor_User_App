import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/auth/forget_password/data/data_source/forget_password_data_source.dart';
import 'package:soor_app/features/auth/forget_password/domain/entities/forget_pass_entity.dart';
import 'package:soor_app/features/auth/forget_password/domain/repository/forget_pass_repo.dart';
import 'package:soor_app/features/auth/login/domain/entities/auth_entity.dart';

@Injectable(as: ForgetPassRepo)
class ForgetPassRepoImp implements ForgetPassRepo {
  ForgetPasswordDataSource forgetPasswordDataSource;

  ForgetPassRepoImp({required this.forgetPasswordDataSource});

  @override
  Future<Either<Failure, ForgetPassEntity>> forgetPassword({
    required String phone,
  }) async {
    try {
      final forgetPassModel = await forgetPasswordDataSource.forgetPassword(
        phone: phone,
      );
      return Right(forgetPassModel);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, AuthEntity>> resendVerifyCode({
    required String phone,
  }) async{
   try{
    final authModel = await forgetPasswordDataSource.resendVerifyCode(
        phone: phone,
      );
      return Right(authModel);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
   }
  }

  @override
  Future<Either<Failure, AuthEntity>> resetPassword({
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async{
    try{
      final authModel = await forgetPasswordDataSource.resetPassword(
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      return Right(authModel);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }

  }

  @override
  Future<Either<Failure, AuthEntity>> verifyCode({
    required String phone,
    required String code,
  }) async{
    try{
      final authModel = await forgetPasswordDataSource.verifyCode(
        phone: phone,
        code: code,
      );
      return Right(authModel);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }

  }
}
