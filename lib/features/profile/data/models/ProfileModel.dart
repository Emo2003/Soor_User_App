import 'package:soor_app/features/profile/domain/entities/profile_entity.dart';

import 'ProfileData.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({super.status, super.message, super.profileData});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      status: json['status'],
      message: json['message'],
      profileData: json['data'] != null
          ? ProfileData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': profileData != null
          ? (profileData as ProfileData).toJson()
          : null,
    };
  }
}
