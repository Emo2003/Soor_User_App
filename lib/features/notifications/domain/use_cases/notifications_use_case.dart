import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/notification_entity.dart';

@injectable
class NotificationsUseCase {
  NotificationRepo notificationRepo;

  NotificationsUseCase({required this.notificationRepo});

  Future<Either<Failure, NotificationEntity>> call({
    required int page,
    required int perPage,
  }) async {
    return await notificationRepo.notifications(page: page, perPage: perPage);
  }
}
