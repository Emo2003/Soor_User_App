import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/notification_entity.dart';

@injectable
class MarkNotificationUseCase {
  NotificationRepo notificationRepo;

  MarkNotificationUseCase({required this.notificationRepo});

  Future<Either<Failure, NotificationEntity>> call({
    required List<int> notificationsId,
  }) async {
    return await notificationRepo.markAsRead(notificationsId: notificationsId);
  }
}
