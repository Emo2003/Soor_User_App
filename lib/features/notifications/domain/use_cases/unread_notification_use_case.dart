import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/notification_data_entity.dart';

@injectable
class UnreadNotificationUseCase {
  NotificationRepo notificationRepo;
  UnreadNotificationUseCase({required this.notificationRepo});

  Future<Either<Failure, NotificationDataEntity>> call() async {
    return await notificationRepo.unReadNotification();
  }
}