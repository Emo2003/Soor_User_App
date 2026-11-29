import '../../domain/entities/auth_entity.dart';
import 'Data.dart';

class AuthModel extends AuthEntity {
  AuthModel({super.status, super.message, super.data, super.verificationCode});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      status: json['status'],
      message: json['message'],
      verificationCode: json['verification_code'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'verification_code': verificationCode,
      'data': (data as Data?)?.toJson(),
    };
  }
}
