import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/repository/home_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/services_entities/home_services_entity.dart';

@injectable
class ServicesUseCase {
  HomeRepo homeRepo;

  ServicesUseCase({required this.homeRepo});

  Future<Either<Failure, HomeServicesEntity>> call({required num? page}) async {
    return await homeRepo.getHomeServices(page: page);
  }
}
