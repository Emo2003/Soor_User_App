import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/services/domain/entities/services_entity.dart';
import 'package:soor_app/features/services/domain/repository/services_repo.dart';

import '../../../../core/error/failure.dart';

@injectable
class ServicesUseCase {
  ServicesRepo servicesRepo;

  ServicesUseCase({required this.servicesRepo});

  Future<Either<Failure, ServicesEntity>> call({required num? page}) async {
    return await servicesRepo.getAllServices(page: page);
  }
}
