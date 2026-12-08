
import 'package:soor_app/features/profile/domain/entities/profile_data_entity.dart';

class ProfileData extends ProfileDataEntity {
  ProfileData({
    super.userId,
    super.userName,
    super.userNickname,
    super.userEmail,
    super.userPhone,
    super.userGender,
    super.userLang,
    super.userCity,
    super.userUniform,
    super.uniformImageUrl,
    super.userStatus,
    super.userActive,
    super.userImg,
    super.img,
    super.avatar,
    super.userType,
    super.userRoleId,
    super.fcmToken,
    super.phoneVerified,
    super.phoneVerifiedAt,
    super.acceptBookings,
    super.adminNotes,
    super.rejectionReason,
    super.applicationStatus,
    super.canAccessApp,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      userId: json['user_id'],
      userName: json['user_name'],
      userNickname: json['user_nickname'],
      userEmail: json['user_email'],
      userPhone: json['user_phone'],
      userGender: json['user_gender'],
      userLang: json['user_lang'] == null
          ? null
          : List<dynamic>.from(json['user_lang']),
      userCity: json['user_city'],
      userUniform: json['user_uniform'] == null
          ? null
          : List<dynamic>.from(json['user_uniform']),
      uniformImageUrl: json['uniform_image_url'],
      userStatus: json['user_status'],
      userActive: json['user_active'],
      userImg: json['user_img'],
      img: json['img'],
      avatar: json['avatar'],
      userType: json['user_type'],
      userRoleId: json['user_role_id'],
      fcmToken: json['fcm_token'],
      phoneVerified: json['phone_verified'],
      phoneVerifiedAt: json['phone_verified_at'],
      acceptBookings: json['accept_bookings'],
      adminNotes: json['admin_notes'],
      rejectionReason: json['rejection_reason'],
      applicationStatus: json['application_status'],
      canAccessApp: json['can_access_app'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'user_nickname': userNickname,
      'user_email': userEmail,
      'user_phone': userPhone,
      'user_gender': userGender,
      'user_lang': userLang,
      'user_city': userCity,
      'user_uniform': userUniform,
      'uniform_image_url': uniformImageUrl,
      'user_status': userStatus,
      'user_active': userActive,
      'user_img': userImg,
      'img': img,
      'avatar': avatar,
      'user_type': userType,
      'user_role_id': userRoleId,
      'fcm_token': fcmToken,
      'phone_verified': phoneVerified,
      'phone_verified_at': phoneVerifiedAt,
      'accept_bookings': acceptBookings,
      'admin_notes': adminNotes,
      'rejection_reason': rejectionReason,
      'application_status': applicationStatus,
      'can_access_app': canAccessApp,
    };
  }
}
