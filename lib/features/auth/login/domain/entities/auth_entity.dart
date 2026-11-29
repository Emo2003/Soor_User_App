import 'data_entity.dart';

class AuthEntity {
  final bool? status;
  final String? message;
  final DataEntity? data;
  final num? verificationCode;

  AuthEntity({
    this.status,
    this.message,
    this.data,
    this.verificationCode,
  });
}