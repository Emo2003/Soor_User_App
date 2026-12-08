import 'profile_data_entity.dart';

class ProfileEntity {
  final bool? status;
  final String? message;
  final ProfileDataEntity? profileData;

  const ProfileEntity({
    this.status,
    this.message,
    this.profileData,
  });
}