import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/home/data/data_source/home_data_source.dart';
import 'package:soor_app/features/home/domain/entities/services_entities/home_services_entity.dart';
import 'package:soor_app/features/home/domain/entities/slides_enities/home_slide_entity.dart';
import 'package:soor_app/features/home/domain/repository/home_repo.dart';

@Injectable(as: HomeRepo)
class HomeRepoImp implements HomeRepo {
  HomeDataSource homeDataSource;

  HomeRepoImp({required this.homeDataSource});

  @override
  Future<Either<Failure, HomeServicesEntity>> getHomeServices({
    required num? page,
  }) async {
    try {
      final result = await homeDataSource.getHomeServices(page: page);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, HomeSlidesEntity>> getHomeSlides() async {
    try {
      final result = await homeDataSource.getSlides();
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
