// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:soor_app/core/network/network_services.dart' as _i539;
import 'package:soor_app/features/auth/forget_password/data/data_source/forget_pass_data_source_imp.dart'
    as _i805;
import 'package:soor_app/features/auth/forget_password/data/data_source/forget_password_data_source.dart'
    as _i51;
import 'package:soor_app/features/auth/forget_password/data/repository/forget_pass_repo_imp.dart'
    as _i186;
import 'package:soor_app/features/auth/forget_password/domain/repository/forget_pass_repo.dart'
    as _i901;
import 'package:soor_app/features/auth/forget_password/domain/use_cases/forget_pass_use_case.dart'
    as _i711;
import 'package:soor_app/features/auth/forget_password/domain/use_cases/resend_verify_use_case.dart'
    as _i758;
import 'package:soor_app/features/auth/forget_password/domain/use_cases/resent_pass_use_case.dart'
    as _i629;
import 'package:soor_app/features/auth/forget_password/domain/use_cases/verify_code_use_case.dart'
    as _i175;
import 'package:soor_app/features/auth/forget_password/presentation/view_model/forget_password_cubit.dart'
    as _i963;
import 'package:soor_app/features/auth/login/data/data_source/login_data_source.dart'
    as _i625;
import 'package:soor_app/features/auth/login/data/data_source/login_data_source_imp.dart'
    as _i567;
import 'package:soor_app/features/auth/login/data/repository/login_repo_imp.dart'
    as _i105;
import 'package:soor_app/features/auth/login/domain/repository/login_repo.dart'
    as _i807;
import 'package:soor_app/features/auth/login/domain/use_cases/login_use_case.dart'
    as _i571;
import 'package:soor_app/features/auth/login/presentation/view_model/login_cubit.dart'
    as _i712;
import 'package:soor_app/features/auth/register/data/data_source/register_data_source.dart'
    as _i213;
import 'package:soor_app/features/auth/register/data/data_source/register_data_source_imp.dart'
    as _i976;
import 'package:soor_app/features/auth/register/data/repository/register_repo_imp.dart'
    as _i100;
import 'package:soor_app/features/auth/register/domain/repository/register_repo.dart'
    as _i866;
import 'package:soor_app/features/auth/register/domain/use_cases/register_use_case.dart'
    as _i791;
import 'package:soor_app/features/auth/register/presentation/view_model/register_cubit.dart'
    as _i514;
import 'package:soor_app/features/booking/data/data_source/booking_data_source.dart'
    as _i719;
import 'package:soor_app/features/booking/data/data_source/booking_data_source_imp.dart'
    as _i314;
import 'package:soor_app/features/booking/data/repository/booking_repo_imp.dart'
    as _i410;
import 'package:soor_app/features/booking/domain/repository/booking_repo.dart'
    as _i504;
import 'package:soor_app/features/booking/domain/use_cases/add_rating_use_case.dart'
    as _i905;
import 'package:soor_app/features/booking/domain/use_cases/booking_use_case.dart'
    as _i188;
import 'package:soor_app/features/booking/domain/use_cases/get_rating_use_case.dart'
    as _i611;
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart'
    as _i215;
import 'package:soor_app/features/chat/data/data_source/chat_data_source.dart'
    as _i288;
import 'package:soor_app/features/chat/data/data_source/chat_data_source_imp.dart'
    as _i30;
import 'package:soor_app/features/chat/data/repository/chat_repo_imp.dart'
    as _i71;
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart'
    as _i226;
import 'package:soor_app/features/chat/domain/use_cases/chat_messages_use_Case.dart'
    as _i85;
import 'package:soor_app/features/chat/domain/use_cases/chats_room_use_case.dart'
    as _i473;
import 'package:soor_app/features/chat/domain/use_cases/chats_unread_use_case.dart'
    as _i198;
import 'package:soor_app/features/chat/domain/use_cases/send_message_use_case.dart'
    as _i882;
import 'package:soor_app/features/chat/domain/use_cases/start_chat_use_case.dart'
    as _i409;
import 'package:soor_app/features/chat/presentation/view_model/chat_cubit.dart'
    as _i703;
import 'package:soor_app/features/home/data/data_source/home_data_source.dart'
    as _i212;
import 'package:soor_app/features/home/data/data_source/home_data_source_imp.dart'
    as _i907;
import 'package:soor_app/features/home/data/repository/home_repo_imp.dart'
    as _i408;
import 'package:soor_app/features/home/domain/repository/home_repo.dart'
    as _i472;
import 'package:soor_app/features/home/domain/use_cases/services_use_case.dart'
    as _i87;
import 'package:soor_app/features/home/domain/use_cases/slides_use_case.dart'
    as _i677;
import 'package:soor_app/features/home/presentation/view_model/home_cubit.dart'
    as _i460;
import 'package:soor_app/features/notifications/data/data_source/notification_data_source.dart'
    as _i592;
import 'package:soor_app/features/notifications/data/data_source/notification_data_source_imp.dart'
    as _i1063;
import 'package:soor_app/features/notifications/data/repository/notification_repo_imp.dart'
    as _i842;
import 'package:soor_app/features/notifications/domain/repository/notification_repo.dart'
    as _i431;
import 'package:soor_app/features/notifications/domain/use_cases/delete_notification_use_case.dart'
    as _i413;
import 'package:soor_app/features/notifications/domain/use_cases/mark_notification_use_case.dart'
    as _i402;
import 'package:soor_app/features/notifications/domain/use_cases/notifications_use_case.dart'
    as _i957;
import 'package:soor_app/features/notifications/domain/use_cases/unread_notification_use_case.dart'
    as _i724;
import 'package:soor_app/features/notifications/presentation/view_model/notification_cubit.dart'
    as _i991;
import 'package:soor_app/features/profile/data/data_source/profile_data_source.dart'
    as _i214;
import 'package:soor_app/features/profile/data/data_source/profile_data_source_imp.dart'
    as _i789;
import 'package:soor_app/features/profile/data/repository/profile_repo_imp.dart'
    as _i313;
import 'package:soor_app/features/profile/domain/repository/profile_repo.dart'
    as _i564;
import 'package:soor_app/features/profile/domain/use_cases/profile_data_use_case.dart'
    as _i883;
import 'package:soor_app/features/profile/domain/use_cases/profile_update_use_case.dart'
    as _i435;
import 'package:soor_app/features/profile/presentation/view_model/profile_cubit.dart'
    as _i121;
import 'package:soor_app/features/services/data/data_source/services_data_source.dart'
    as _i532;
import 'package:soor_app/features/services/data/data_source/services_data_source_imp.dart'
    as _i520;
import 'package:soor_app/features/services/data/repository/services_repo_imp.dart'
    as _i406;
import 'package:soor_app/features/services/domain/repository/services_repo.dart'
    as _i161;
import 'package:soor_app/features/services/domain/use_cases/create_booking_use_case.dart'
    as _i803;
import 'package:soor_app/features/services/domain/use_cases/services_use_case.dart'
    as _i199;
import 'package:soor_app/features/services/presentation/view_model/services_cubit.dart'
    as _i411;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i539.NetworkService>(() => _i539.NetworkService());
    gh.factory<_i532.ServicesDataSource>(
      () => _i520.ServicesDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i51.ForgetPasswordDataSource>(
      () => _i805.ForgetPassDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i625.LoginDataSource>(
      () =>
          _i567.LoginDataSourceImp(networkService: gh<_i539.NetworkService>()),
    );
    gh.factory<_i212.HomeDataSource>(
      () => _i907.HomeDataSourceImp(networkService: gh<_i539.NetworkService>()),
    );
    gh.factory<_i288.ChatDataSource>(
      () => _i30.ChatDataSourceImp(networkService: gh<_i539.NetworkService>()),
    );
    gh.factory<_i719.BookingDataSource>(
      () => _i314.BookingDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i213.RegisterDataSource>(
      () => _i976.RegisterDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i472.HomeRepo>(
      () => _i408.HomeRepoImp(homeDataSource: gh<_i212.HomeDataSource>()),
    );
    gh.factory<_i592.NotificationDataSource>(
      () => _i1063.NotificationDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i226.ChatRepo>(
      () => _i71.ChatRepoImp(chatDataSource: gh<_i288.ChatDataSource>()),
    );
    gh.factory<_i431.NotificationRepo>(
      () => _i842.NotificationRepoImp(
        notificationDataSource: gh<_i592.NotificationDataSource>(),
      ),
    );
    gh.factory<_i214.ProfileDataSource>(
      () => _i789.ProfileDataSourceImp(gh<_i539.NetworkService>()),
    );
    gh.factory<_i87.ServicesUseCase>(
      () => _i87.ServicesUseCase(homeRepo: gh<_i472.HomeRepo>()),
    );
    gh.factory<_i677.SlidesUseCase>(
      () => _i677.SlidesUseCase(homeRepo: gh<_i472.HomeRepo>()),
    );
    gh.factory<_i460.HomeCubit>(
      () => _i460.HomeCubit(
        gh<_i87.ServicesUseCase>(),
        gh<_i677.SlidesUseCase>(),
      ),
    );
    gh.factory<_i901.ForgetPassRepo>(
      () => _i186.ForgetPassRepoImp(
        forgetPasswordDataSource: gh<_i51.ForgetPasswordDataSource>(),
      ),
    );
    gh.factory<_i85.ChatMessagesUseCase>(
      () => _i85.ChatMessagesUseCase(chatRepo: gh<_i226.ChatRepo>()),
    );
    gh.factory<_i473.ChatsRoomUseCase>(
      () => _i473.ChatsRoomUseCase(chatRepo: gh<_i226.ChatRepo>()),
    );
    gh.factory<_i198.ChatsUnreadUseCase>(
      () => _i198.ChatsUnreadUseCase(chatRepo: gh<_i226.ChatRepo>()),
    );
    gh.factory<_i882.SendMessageUseCase>(
      () => _i882.SendMessageUseCase(chatRepo: gh<_i226.ChatRepo>()),
    );
    gh.factory<_i409.StartChatUseCase>(
      () => _i409.StartChatUseCase(chatRepo: gh<_i226.ChatRepo>()),
    );
    gh.factory<_i564.ProfileRepo>(
      () => _i313.ProfileRepoImp(gh<_i214.ProfileDataSource>()),
    );
    gh.factory<_i504.BookingRepo>(
      () => _i410.BookingRepoImp(
        bookingDataSource: gh<_i719.BookingDataSource>(),
      ),
    );
    gh.factory<_i703.ChatCubit>(
      () => _i703.ChatCubit(
        chatMessagesUseCase: gh<_i85.ChatMessagesUseCase>(),
        chatsUnreadUseCase: gh<_i198.ChatsUnreadUseCase>(),
        chatsRoomUseCase: gh<_i473.ChatsRoomUseCase>(),
        sendMessageUseCase: gh<_i882.SendMessageUseCase>(),
        startChatUseCase: gh<_i409.StartChatUseCase>(),
      ),
    );
    gh.factory<_i161.ServicesRepo>(
      () => _i406.ServicesRepoImp(
        servicesDataSource: gh<_i532.ServicesDataSource>(),
      ),
    );
    gh.factory<_i866.RegisterRepo>(
      () => _i100.RegisterRepoImp(
        registerDataSource: gh<_i213.RegisterDataSource>(),
      ),
    );
    gh.factory<_i905.AddRatingUseCase>(
      () => _i905.AddRatingUseCase(bookingRepo: gh<_i504.BookingRepo>()),
    );
    gh.factory<_i188.BookingUseCase>(
      () => _i188.BookingUseCase(bookingRepo: gh<_i504.BookingRepo>()),
    );
    gh.factory<_i611.GetRatingUseCase>(
      () => _i611.GetRatingUseCase(bookingRepo: gh<_i504.BookingRepo>()),
    );
    gh.factory<_i807.LoginRepo>(
      () => _i105.LoginRepoImp(loginDataSource: gh<_i625.LoginDataSource>()),
    );
    gh.factory<_i803.CreateBookingUseCase>(
      () => _i803.CreateBookingUseCase(servicesRepo: gh<_i161.ServicesRepo>()),
    );
    gh.factory<_i199.ServicesUseCase>(
      () => _i199.ServicesUseCase(servicesRepo: gh<_i161.ServicesRepo>()),
    );
    gh.factory<_i413.DeleteNotificationUseCase>(
      () => _i413.DeleteNotificationUseCase(
        notificationRepo: gh<_i431.NotificationRepo>(),
      ),
    );
    gh.factory<_i402.MarkNotificationUseCase>(
      () => _i402.MarkNotificationUseCase(
        notificationRepo: gh<_i431.NotificationRepo>(),
      ),
    );
    gh.factory<_i957.NotificationsUseCase>(
      () => _i957.NotificationsUseCase(
        notificationRepo: gh<_i431.NotificationRepo>(),
      ),
    );
    gh.factory<_i724.UnreadNotificationUseCase>(
      () => _i724.UnreadNotificationUseCase(
        notificationRepo: gh<_i431.NotificationRepo>(),
      ),
    );
    gh.factory<_i571.LoginUseCase>(
      () => _i571.LoginUseCase(loginRepo: gh<_i807.LoginRepo>()),
    );
    gh.factory<_i711.ForgetPassUseCase>(
      () => _i711.ForgetPassUseCase(forgetPassRepo: gh<_i901.ForgetPassRepo>()),
    );
    gh.factory<_i758.ResendVerifyUseCase>(
      () =>
          _i758.ResendVerifyUseCase(forgetPassRepo: gh<_i901.ForgetPassRepo>()),
    );
    gh.factory<_i629.ResentPassUseCase>(
      () => _i629.ResentPassUseCase(forgetPassRepo: gh<_i901.ForgetPassRepo>()),
    );
    gh.factory<_i175.VerifyCodeUseCase>(
      () => _i175.VerifyCodeUseCase(forgetPassRepo: gh<_i901.ForgetPassRepo>()),
    );
    gh.factory<_i991.NotificationCubit>(
      () => _i991.NotificationCubit(
        notificationsUseCase: gh<_i957.NotificationsUseCase>(),
        unreadNotificationUseCase: gh<_i724.UnreadNotificationUseCase>(),
        markAsReadNotificationUseCase: gh<_i402.MarkNotificationUseCase>(),
        deleteNotificationUseCase: gh<_i413.DeleteNotificationUseCase>(),
      ),
    );
    gh.factory<_i791.RegisterUseCase>(
      () => _i791.RegisterUseCase(registerRepo: gh<_i866.RegisterRepo>()),
    );
    gh.factory<_i514.RegisterCubit>(
      () => _i514.RegisterCubit(registerRepo: gh<_i866.RegisterRepo>()),
    );
    gh.factory<_i215.BookingCubit>(
      () => _i215.BookingCubit(
        bookingUseCase: gh<_i188.BookingUseCase>(),
        addRatingUseCase: gh<_i905.AddRatingUseCase>(),
        getRatingUseCase: gh<_i611.GetRatingUseCase>(),
      ),
    );
    gh.factory<_i883.ProfileDataUseCase>(
      () => _i883.ProfileDataUseCase(profileRepo: gh<_i564.ProfileRepo>()),
    );
    gh.factory<_i435.ProfileUpdateUseCase>(
      () => _i435.ProfileUpdateUseCase(profileRepo: gh<_i564.ProfileRepo>()),
    );
    gh.factory<_i411.ServicesCubit>(
      () => _i411.ServicesCubit(
        servicesUseCase: gh<_i87.ServicesUseCase>(),
        createBookingUseCase: gh<_i803.CreateBookingUseCase>(),
      ),
    );
    gh.factory<_i712.LoginCubit>(
      () => _i712.LoginCubit(loginUseCase: gh<_i571.LoginUseCase>()),
    );
    gh.factory<_i963.ForgetPasswordCubit>(
      () => _i963.ForgetPasswordCubit(
        verifyCodeUseCase: gh<_i175.VerifyCodeUseCase>(),
        resentPassUseCase: gh<_i629.ResentPassUseCase>(),
        resendVerifyUseCase: gh<_i758.ResendVerifyUseCase>(),
        forgetPassUseCase: gh<_i711.ForgetPassUseCase>(),
      ),
    );
    gh.factory<_i121.ProfileCubit>(
      () => _i121.ProfileCubit(
        profileUpdateUseCase: gh<_i435.ProfileUpdateUseCase>(),
        profileDataUseCase: gh<_i883.ProfileDataUseCase>(),
      ),
    );
    return this;
  }
}
