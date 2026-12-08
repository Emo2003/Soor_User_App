import 'package:soor_app/features/profile/domain/entities/profile_entity.dart';

sealed class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileDataLoading extends ProfileState {}

class ProfileDataSuccess extends ProfileState {
  final ProfileEntity profile;

  ProfileDataSuccess(this.profile);
}

class ProfileDataError extends ProfileState {
  final String errorMessage;

  ProfileDataError(this.errorMessage);
}

class ProfileUpdateLoading extends ProfileState {}

class ProfileUpdateSuccess extends ProfileState {
  final ProfileEntity profile;

  ProfileUpdateSuccess(this.profile);
}

class ProfileUpdateError extends ProfileState {
  final String errorMessage;

  ProfileUpdateError(this.errorMessage);
}
