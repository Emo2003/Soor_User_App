import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/notification_entity.dart';

@injectable
class DeleteNotificationUseCase {
  NotificationRepo notificationRepo;

  DeleteNotificationUseCase({required this.notificationRepo});

  Future<Either<Failure, NotificationEntity>> call({
    required List<int> notificationsId,
  }) async {
    return await notificationRepo.deleteNotification(
      notificationsId: notificationsId,
    );
  }
}
