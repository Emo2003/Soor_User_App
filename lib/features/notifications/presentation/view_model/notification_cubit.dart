import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/notifications/domain/use_cases/delete_notification_use_case.dart';
import 'package:soor_app/features/notifications/domain/use_cases/notifications_use_case.dart';
import 'package:soor_app/features/notifications/domain/use_cases/unread_notification_use_case.dart';
import 'package:soor_app/features/notifications/presentation/view_model/notification_state.dart';

import '../../domain/use_cases/mark_notification_use_case.dart';

@injectable
class NotificationCubit extends Cubit<NotificationState> {
  NotificationsUseCase notificationsUseCase;
  UnreadNotificationUseCase unreadNotificationUseCase;
  MarkNotificationUseCase markAsReadNotificationUseCase;
  DeleteNotificationUseCase deleteNotificationUseCase;

  NotificationCubit({
    required this.notificationsUseCase,
    required this.unreadNotificationUseCase,
    required this.markAsReadNotificationUseCase,
    required this.deleteNotificationUseCase,
  }) : super(NotificationInitial());

  static NotificationCubit get(BuildContext context) =>
      BlocProvider.of(context);
  int unreadCount = 0;
  int currentPage = 1;
  int totalPages = 15;

  Future<void> fetchNotifications() async {
    emit(NotificationsLoading());
    final result = await notificationsUseCase.call(
      page: currentPage,
      perPage: totalPages,
    );
    result.fold(
      (failure) => emit(NotificationsFailure(failure.message)),
      (notifications) =>
          emit(NotificationsSuccess(notifications.data?.notifications ?? [])),
    );
  }

  Future<void> fetchUnreadNotifications() async {
    emit(UnreadNotificationLoading());
    final result = await unreadNotificationUseCase.call();
    result.fold(
      (failure) => emit(UnreadNotificationFailure(failure.message)),
      (notifications) =>
          emit(UnreadNotificationSuccess(notifications.unreadCount)),
    );
  }

  Future<void> markNotificationAsRead({
    required List<int> notificationIds,
  }) async {
    emit(MarkNotificationLoading());
    final result = await markAsReadNotificationUseCase.call(
      notificationsId: notificationIds,
    );
    await result.fold<Future<void>>(
      (failure) async => emit(MarkNotificationFailure(failure.message)),
      (notification) async {
        emit(MarkNotificationSuccess(notification.message));
        await fetchNotifications();
      },
    );
  }

  Future<void> deleteNotification({required List<int> notificationIds,}) async {
    emit(DeleteNotificationLoading());
    final result = await deleteNotificationUseCase.call(
      notificationsId: notificationIds,
    );
    result.fold(
      (failure) => emit(DeleteNotificationFailure(failure.message)),
      (notification) => emit(DeleteNotificationSuccess(notification.message)),
    );
  }
}
