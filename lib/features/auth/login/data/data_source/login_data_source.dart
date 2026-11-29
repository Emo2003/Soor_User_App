import 'package:soor_app/features/auth/login/data/models/AuthModel.dart';

abstract class LoginDataSource {
  Future<AuthModel> login({
    required String phone,
    required String password,
    required String oneSignalId,
  });
}