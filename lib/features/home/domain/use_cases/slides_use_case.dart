import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/repository/home_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/slides_enities/home_slide_entity.dart';

@injectable
class SlidesUseCase {
  HomeRepo homeRepo;

  SlidesUseCase({required this.homeRepo});

  Future<Either<Failure, HomeSlidesEntity>> call() async {
    return await homeRepo.getHomeSlides();
  }
}
