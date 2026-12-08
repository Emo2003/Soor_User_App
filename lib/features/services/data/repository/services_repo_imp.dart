import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/services/data/data_source/services_data_source.dart';
import 'package:soor_app/features/services/domain/entities/services_entity.dart';
import 'package:soor_app/features/services/domain/repository/services_repo.dart';

@Injectable(as: ServicesRepo)
class ServicesRepoImp implements ServicesRepo {
  ServicesDataSource servicesDataSource;

  ServicesRepoImp({required this.servicesDataSource});

  @override
  Future<Either<Failure, ServicesEntity>> getAllServices({
    required num? page,
  }) async {
    try {
      final result = await servicesDataSource.getAllServices(page: page);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
