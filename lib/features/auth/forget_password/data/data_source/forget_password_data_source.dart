import '../../../login/data/models/AuthModel.dart';
import '../models/Forget_pass_model.dart';

abstract class ForgetPasswordDataSource {
  Future<ForgetPassModel> forgetPassword({required String phone});

  Future<AuthModel> resetPassword({
    required String phone,
    required String password,
    required String passwordConfirmation,
  });

  Future<AuthModel> verifyCode({required String phone, required String code});

  Future<AuthModel> resendVerifyCode({required String phone});
}
