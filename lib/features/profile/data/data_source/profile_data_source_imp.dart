import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/profile/data/data_source/profile_data_source.dart';
import 'package:soor_app/features/profile/data/models/ProfileModel.dart';

@Injectable(as: ProfileDataSource)
class ProfileDataSourceImp implements ProfileDataSource {
  NetworkService networkService;

  ProfileDataSourceImp(this.networkService);

  @override
  Future<ProfileModel> getProfileData() async {
    final response = await networkService.dio.get(Constant.profileData);
    final profileModel = ProfileModel.fromJson(response.data);
    return profileModel;
  }

  @override
  Future<ProfileModel> updateProfileData({
    required String name,
    required String email,
    required String phone,
    String? password,
    String? passwordConfirmation,
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'phone': phone,
      'email': email,
    };

    if (password != null && password.isNotEmpty) {
      data['password'] = password;
      data['confirm_password'] = passwordConfirmation;
    }

    final response = await networkService.dio.post(
      Constant.profileUpdate,
      data: data,
    );
    final profileModel = ProfileModel.fromJson(response.data);
    return profileModel;
  }
}
