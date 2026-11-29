class UserEntity {
  final num? userId;
  final String? userName;
  final String? userEmail;
  final String? userPhone;
  final dynamic userGender;
  final dynamic userCity;
  final String? userStatus;
  final String? userImg;
  final String? userType;
  final num? userRoleId;
  final String? fcmToken;
  final String? phoneVerifiedAt;
  final bool? acceptBookings;
  final dynamic applicationStatus;
  final bool? canAccessApp;

  UserEntity({
    this.userId,
    this.userName,
    this.userEmail,
    this.userPhone,
    this.userGender,
    this.userCity,
    this.userStatus,
    this.userImg,
    this.userType,
    this.userRoleId,
    this.fcmToken,
    this.phoneVerifiedAt,
    this.acceptBookings,
    this.applicationStatus,
    this.canAccessApp,
  });
}