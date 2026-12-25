import 'package:dartz/dartz.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_data_entity.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_entity.dart';

abstract class NotificationRepo {
  Future<Either<Failure, NotificationEntity>> notifications({
    required int page,
    required int perPage,
  });

  Future<Either<Failure, NotificationDataEntity>> unReadNotification();

  Future<Either<Failure, NotificationEntity>> markAsRead({
    required List<int> notificationsId,
  });

  Future<Either<Failure, NotificationEntity>> deleteNotification({
    required List<int> notificationsId,
  });
}
