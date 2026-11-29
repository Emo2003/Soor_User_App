import 'package:soor_app/features/auth/login/data/models/AuthModel.dart';

abstract class RegisterDataSource {
  Future<AuthModel> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String oneSignalId,
    required String confirmPassword,
    required String userType,
    required int termAccepted,
  });
}