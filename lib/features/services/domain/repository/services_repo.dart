import 'package:dartz/dartz.dart';
import 'package:soor_app/features/services/domain/entities/services_entity.dart';

import '../../../../core/error/failure.dart';

abstract class ServicesRepo {
  Future<Either<Failure, ServicesEntity>> getAllServices({required num? page});
}
