import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/repository/home_repo.dart';

import '../../../../core/error/failure.dart';
import '../../../services/domain/entities/services_entity.dart';

@injectable
class ServicesUseCase {
  HomeRepo homeRepo;

  ServicesUseCase({required this.homeRepo});

  Future<Either<Failure, ServicesEntity>> call({required num? page}) async {
    return await homeRepo.getHomeServices(page: page);
  }
}
