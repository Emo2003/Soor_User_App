import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/profile/domain/use_cases/profile_data_use_case.dart';
import 'package:soor_app/features/profile/domain/use_cases/profile_update_use_case.dart';
import 'package:soor_app/features/profile/presentation/view_model/profile_state.dart';

import '../../domain/entities/profile_entity.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileUpdateUseCase profileUpdateUseCase;
  ProfileDataUseCase profileDataUseCase;

  ProfileCubit({
    required this.profileUpdateUseCase,
    required this.profileDataUseCase,
  }) : super(ProfileInitial());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConfirmationController =
      TextEditingController();

  ProfileEntity? profileData;

  static ProfileCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> getProfileData() async {
    emit(ProfileDataLoading());

    final result = await profileDataUseCase();

    result.fold((failure) => emit(ProfileDataError(failure.toString())), (
      profile,
    ) {
      profileData = profile;

      emit(ProfileDataSuccess(profile));
    });
  }

  Future<void> updateProfileData() async {
    emit(ProfileUpdateLoading());

    final result = await profileUpdateUseCase(
      name: nameController.text,
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text.trim(),
      passwordConfirmation: passwordConfirmationController.text.trim(),
    );

    result.fold((failure) => emit(ProfileUpdateError(failure.toString())), (
      profile,
    ) async{
      profileData = profile;
      emit(ProfileUpdateSuccess(profile));
      await getProfileData();
    });
  }
}
