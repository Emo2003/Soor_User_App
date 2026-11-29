import 'user_entity.dart';

class DataEntity {
  final UserEntity? user;
  final String? token;
  final String? tokenType;
  final bool? canAccessApp;
  final String? applicationStatus;

  DataEntity({
    this.user,
    this.token,
    this.tokenType,
    this.canAccessApp,
    this.applicationStatus,
  });
}