import 'package:dartz/dartz.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/home/domain/entities/services_entities/home_services_entity.dart';
import 'package:soor_app/features/home/domain/entities/slides_enities/home_slide_entity.dart';

abstract class HomeRepo {
  Future<Either<Failure, HomeSlidesEntity>> getHomeSlides();

  Future<Either<Failure, HomeServicesEntity>> getHomeServices({
    required num? page,
  });
}
