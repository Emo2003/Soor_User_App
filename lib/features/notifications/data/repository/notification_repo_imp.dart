import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/notifications/data/data_source/notification_data_source.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_data_entity.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart';

@Injectable(as: NotificationRepo)
class NotificationRepoImp implements NotificationRepo {
  NotificationDataSource notificationDataSource;

  NotificationRepoImp({required this.notificationDataSource});

  @override
  Future<Either<Failure, NotificationEntity>> deleteNotification({
    required List<int> notificationsId,
  }) async {
    try {
      final result = await notificationDataSource.deleteNotification(
        notificationsId: notificationsId,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, NotificationEntity>> markAsRead({
    required List<int> notificationsId,
  }) async {
    try {
      final result = await notificationDataSource.markAsRead(
        notificationsId: notificationsId,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, NotificationEntity>> notifications({
    required int page,
    required int perPage,
  }) async {
    try {
      final result = await notificationDataSource.notifications(
        page: page,
        perPage: perPage,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, NotificationDataEntity>> unReadNotification() async {
    try {
      final result = await notificationDataSource.unReadNotification();
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
