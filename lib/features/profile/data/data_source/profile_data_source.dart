import 'package:soor_app/features/profile/data/models/ProfileModel.dart';

abstract class ProfileDataSource {
  Future<ProfileModel> getProfileData();

  Future<ProfileModel> updateProfileData({
    required String name,
    required String email,
    required String phone,
     String? password,
     String? passwordConfirmation,
  });
}
