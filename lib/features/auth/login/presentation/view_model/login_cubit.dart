import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/login/domain/use_cases/login_use_case.dart';
import 'package:soor_app/features/auth/login/presentation/view_model/login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginUseCase loginUseCase;

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  static LoginCubit get(BuildContext context) {
    return BlocProvider.of<LoginCubit>(context);
  }

  Future<void> login() async {
    emit(LoginLoading());
    final result = await loginUseCase(
      phone: phoneController.text,
      password: passwordController.text,
      oneSignalId: 'your-onesignal-id',
    );

    result.fold(
      (failure) {
        emit(LoginFailure(errorMessage: failure.message));
      },
      (loginEntity) {
        final user = loginEntity.data?.user;

        if (user == null) {
          emit(
            LoginFailure(
              errorMessage: 'User data is missing from API response',
            ),
          );
          return;
        }

        emit(LoginSuccess(userEntity: user));
      },
    );
  }
}
