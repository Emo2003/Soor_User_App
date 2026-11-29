import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/auth/register/domain/repository/register_repo.dart';
import 'package:soor_app/features/auth/register/presentation/view_model/register_state.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterRepo registerRepo;

  RegisterCubit({required this.registerRepo}) : super(RegisterInitialState());

  static RegisterCubit get(BuildContext context) {
    return BlocProvider.of<RegisterCubit>(context);
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool termAccepted = false;

  void changeTermAccepted(bool value) {
    termAccepted = value;
    emit(RegisterInitialState());
  }

  Future<void> register() async {
    emit(RegisterLoadingState());
    final result = await registerRepo.register(
      name: nameController.text,
      phone: phoneController.text,
      email: emailController.text,
      password: passwordController.text,
      oneSignalId: 'your-onesignal-id',
      confirmPassword: confirmPasswordController.text,
      userType: 'user',
      termAccepted: termAccepted ? 1 : 0,
    );

    result.fold(
      (failure) {
        emit(RegisterErrorState(message: failure.message));
      },
      (userEntity) {
        final user = userEntity.data?.user;

        if (user == null) {
          emit(
            RegisterErrorState(
              message: 'User data is missing from API response',
            ),
          );
          return;
        }

        emit(RegisterSuccessState(registerResponse: user));
      },
    );
  }
}
