class ProfileDataEntity {
  final num? userId;
  final String? userName;
  final dynamic userNickname;
  final String? userEmail;
  final String? userPhone;
  final dynamic userGender;
  final List<dynamic>? userLang;
  final dynamic userCity;
  final List<dynamic>? userUniform;
  final dynamic uniformImageUrl;
  final String? userStatus;
  final bool? userActive;
  final String? userImg;
  final String? img;
  final String? avatar;
  final String? userType;
  final num? userRoleId;
  final String? fcmToken;
  final bool? phoneVerified;
  final dynamic phoneVerifiedAt;
  final bool? acceptBookings;
  final dynamic adminNotes;
  final dynamic rejectionReason;
  final dynamic applicationStatus;
  final bool? canAccessApp;

  const ProfileDataEntity({
    this.userId,
    this.userName,
    this.userNickname,
    this.userEmail,
    this.userPhone,
    this.userGender,
    this.userLang,
    this.userCity,
    this.userUniform,
    this.uniformImageUrl,
    this.userStatus,
    this.userActive,
    this.userImg,
    this.img,
    this.avatar,
    this.userType,
    this.userRoleId,
    this.fcmToken,
    this.phoneVerified,
    this.phoneVerifiedAt,
    this.acceptBookings,
    this.adminNotes,
    this.rejectionReason,
    this.applicationStatus,
    this.canAccessApp,
  });
}