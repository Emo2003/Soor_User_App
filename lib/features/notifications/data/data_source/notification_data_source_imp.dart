import 'package:injectable/injectable.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/notifications/data/data_source/notification_data_source.dart';
import 'package:soor_app/features/notifications/data/models/NotificationData.dart';
import 'package:soor_app/features/notifications/data/models/NotificationModel.dart';

import '../../../../core/const/constant.dart';

@Injectable(as: NotificationDataSource)
class NotificationDataSourceImp implements NotificationDataSource {
  NetworkService networkService;

  NotificationDataSourceImp({required this.networkService});

  @override
  Future<NotificationModel> deleteNotification({
    required List<int> notificationsId,
  }) async {
    final response = await networkService.dio.post(
      Constant.deleteNotification,
      data: {"notifications_ids": notificationsId},
    );
    return NotificationModel.fromJson(response.data);
  }

  @override
  Future<NotificationModel> markAsRead({
    required List<int> notificationsId,
  }) async {
    final response = await networkService.dio.post(
      Constant.markNotification,
      data: {"notifications_ids": notificationsId},
    );
    return NotificationModel.fromJson(response.data);
  }

  @override
  Future<NotificationModel> notifications({
    required int page,
    required int perPage,
  }) async {
    final response = await networkService.dio.get(
      Constant.notification,
      queryParameters: {"page": page, "per_page": perPage},
    );
    return NotificationModel.fromJson(response.data);
  }

  @override
  Future<NotificationData> unReadNotification() async {
    final response = await networkService.dio.get(Constant.unreadNotification);
    return NotificationData.fromJson(response.data);
  }
}
