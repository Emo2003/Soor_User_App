import 'package:soor_app/features/auth/login/domain/entities/user_entity.dart';

sealed class RegisterState {}

final class RegisterInitialState extends RegisterState {}

final class RegisterLoadingState extends RegisterState {}

final class RegisterSuccessState extends RegisterState {
  final UserEntity registerResponse;

  RegisterSuccessState({required this.registerResponse});
}

final class RegisterErrorState extends RegisterState {
  final String message;

  RegisterErrorState({required this.message});
}
