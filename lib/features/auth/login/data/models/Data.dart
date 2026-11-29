import '../../domain/entities/data_entity.dart';
import 'User.dart';

class Data extends DataEntity {
  Data({
    super.user,
    super.token,
    super.tokenType,
    super.canAccessApp,
    super.applicationStatus,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: json['user'] != null
          ? User.fromJson(json['user'])
          : null,
      token: json['token'],
      tokenType: json['token_type'],
      canAccessApp: json['can_access_app'],
      applicationStatus: json['application_status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': (user as User?)?.toJson(),
      'token': token,
      'token_type': tokenType,
      'can_access_app': canAccessApp,
      'application_status': applicationStatus,
    };
  }
}