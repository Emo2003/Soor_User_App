import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:soor_app/features/auth/forget_password/presentation/view/forget_password_page.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view/password_changed_page.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view/verify_user_page.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view/reset_pass_page.dart';
import 'package:soor_app/features/auth/forget_password/presentation/view_model/forget_password_cubit.dart';

import 'package:soor_app/features/auth/login/presentation/view/login_page.dart';
import 'package:soor_app/features/auth/login/presentation/view_model/login_cubit.dart';

import 'package:soor_app/features/auth/register/presentation/view/signup_page.dart';
import 'package:soor_app/features/auth/register/presentation/view_model/register_cubit.dart';

import 'package:soor_app/features/booking/presentation/view/booking_details.dart';
import 'package:soor_app/features/booking/presentation/view/booking_page.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';

import 'package:soor_app/features/chat/presentation/view/call_page.dart';
import 'package:soor_app/features/chat/presentation/view/chat_page.dart';
import 'package:soor_app/features/chat/presentation/view/chats_page.dart';
import 'package:soor_app/features/chat/presentation/view_model/chat_cubit.dart';

import 'package:soor_app/features/home/presentation/view/home_page.dart';
import 'package:soor_app/features/home/presentation/view_model/home_cubit.dart';

import 'package:soor_app/features/layout/layout_page.dart';

import 'package:soor_app/features/location/choose_location_page.dart';
import 'package:soor_app/features/confirm_location/confirm_location_page.dart';

import 'package:soor_app/features/notifications/presentation/view/notification_page.dart';

import 'package:soor_app/features/orders/order_details_page.dart';
import 'package:soor_app/features/orders/order_review_page.dart';
import 'package:soor_app/features/orders/widget/success_order_page.dart';

import 'package:soor_app/features/profile/presentation/view/policy_page.dart';
import 'package:soor_app/features/profile/presentation/view/profile_page.dart';
import 'package:soor_app/features/profile/presentation/view/user_edit_page.dart';
import 'package:soor_app/features/profile/presentation/view_model/profile_cubit.dart';

import 'package:soor_app/features/services/presentation/view/services_page.dart';
import 'package:soor_app/features/services/presentation/view_model/services_cubit.dart';

import '../../features/notifications/presentation/view_model/notification_cubit.dart';
import '../config/get_config.dart';
import '../services/storage_services.dart';
import 'routes_name.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesName.login,

    redirect: (context, state) async {
      final token = await StorageService.getToken();
      final isLoggedIn = token?.isNotEmpty ?? false;

      final publicRoutes = {
        RoutesName.login,
        RoutesName.signUp,
        RoutesName.forgetPassword,
        RoutesName.verifyUser,
        RoutesName.resetPassword,
        RoutesName.passwordChanged,
      };

      final isPublicRoute = publicRoutes.contains(state.uri.path);

      if (isLoggedIn && isPublicRoute) {
        return RoutesName.home;
      }

      if (!isLoggedIn && !isPublicRoute) {
        return RoutesName.login;
      }

      return null;
    },

    routes: [
      GoRoute(
        path: RoutesName.login,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: const LoginPage(),
        ),
      ),

      GoRoute(
        path: RoutesName.signUp,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<RegisterCubit>(),
          child: const SignupPage(),
        ),
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => getIt<ForgetPasswordCubit>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutesName.forgetPassword,
            builder: (context, state) => const ForgetPasswordPage(),
          ),
          GoRoute(
            path: RoutesName.verifyUser,
            builder: (context, state) => const VerifyUserPage(),
          ),
          GoRoute(
            path: RoutesName.resetPassword,
            builder: (context, state) => const ResetPassPage(),
          ),
          GoRoute(
            path: RoutesName.passwordChanged,
            builder: (context, state) => const PasswordChangedPage(),
          ),
        ],
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return LayoutPage(navigationShell: navigationShell);
        },

        branches: [
          StatefulShellBranch(
            routes: [
              ShellRoute(
                builder: (context, state, child) {
                  return MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (_) => getIt<HomeCubit>()
                          ..getHomeSlides()
                          ..getHomeServices(),
                      ),
                      BlocProvider(
                        create: (_) =>
                            getIt<NotificationCubit>()..fetchNotifications(),
                      ),
                    ],
                    child: child,
                  );
                },
                routes: [
                  GoRoute(
                    path: RoutesName.home,
                    builder: (context, state) => const HomePage(),
                  ),
                  GoRoute(
                    path: RoutesName.notification,
                    builder: (context, state) => const NotificationPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              ShellRoute(
                builder: (context, state, child) {
                  return BlocProvider(
                    create: (_) => getIt<BookingCubit>(),
                    child: child,
                  );
                },
                routes: [
                  GoRoute(
                    path: RoutesName.services,
                    builder: (context, state) => BlocProvider(
                      create: (_) => getIt<ServicesCubit>()..getAllServices(),
                      child: const ServicesPage(),
                    ),
                    routes: [
                      GoRoute(
                        path: 'orderDetails',
                        builder: (context, state) => const OrderDetailsPage(),
                      ),
                      GoRoute(
                        path: 'orderReview',
                        builder: (context, state) => const OrderReviewPage(),
                      ),
                      GoRoute(
                        path: 'location',
                        builder: (context, state) => const ChooseLocationPage(),
                      ),
                      GoRoute(
                        path: 'confirmLocation',
                        builder: (context, state) =>
                            const ConfirmLocationPage(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutesName.booking,
                builder: (context, state) => BlocProvider(
                  create: (_) => getIt<BookingCubit>()..getBookingDetails(),
                  child: const BookingPage(),
                ),
                routes: [
                  GoRoute(
                    path: 'bookingDetails',
                    builder: (context, state) => const BookingDetails(),
                  ),
                ],
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              ShellRoute(
                builder: (context, state, child) {
                  return BlocProvider(
                    create: (_) => getIt<ProfileCubit>()..getProfileData(),
                    child: child,
                  );
                },
                routes: [
                  GoRoute(
                    path: RoutesName.profile,
                    builder: (context, state) => const ProfilePage(),
                  ),

                  GoRoute(
                    path: RoutesName.account,
                    builder: (context, state) => const UserEditPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => getIt<ChatCubit>()..getChatRoom(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutesName.chats,
            builder: (context, state) => const ChatsPage(),
          ),
          GoRoute(
            path: RoutesName.chat,
            builder: (context, state) => const ChatPage(),
          ),
          GoRoute(
            path: RoutesName.call,
            builder: (context, state) => const CallPage(),
          ),
        ],
      ),

      GoRoute(
        path: RoutesName.policy,
        builder: (context, state) => const PolicyPage(),
      ),

      GoRoute(
        path: RoutesName.orderSuccess,
        builder: (context, state) => const SuccessOrderPage(),
      ),
    ],

    errorBuilder: (context, state) {
      return const Scaffold(body: Center(child: Text('Page not found')));
    },
  );
}
