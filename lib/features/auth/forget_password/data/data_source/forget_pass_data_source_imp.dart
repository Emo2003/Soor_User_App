import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/auth/forget_password/data/data_source/forget_password_data_source.dart';
import 'package:soor_app/features/auth/forget_password/data/models/Forget_pass_model.dart';
import 'package:soor_app/features/auth/login/data/models/AuthModel.dart';

@Injectable(as: ForgetPasswordDataSource)
class ForgetPassDataSourceImp implements ForgetPasswordDataSource {
  NetworkService networkService;

  ForgetPassDataSourceImp({required this.networkService});

  @override
  Future<ForgetPassModel> forgetPassword({required String phone}) async {
    final response = await networkService.dio.post(
      Constant.forgetPassPath,
      data: {'phone': phone},
    );
    final forgetPassModel = ForgetPassModel.fromJson(response.data);
    return forgetPassModel;
  }

  @override
  Future<AuthModel> resendVerifyCode({required String phone}) async {
    final response = await networkService.dio.post(
      Constant.resendCode,
      data: {'phone': phone},
    );
    final authModel = AuthModel.fromJson(response.data);
    return authModel;
  }

  @override
  Future<AuthModel> resetPassword({
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await networkService.dio.post(
      Constant.resetPass,
      data: {
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );
    final authModel = AuthModel.fromJson(response.data);
    return authModel;
  }

  @override
  Future<AuthModel> verifyCode({
    required String phone,
    required String code,
  }) async {
    final response = await networkService.dio.post(
      Constant.verifyCode,
      data: {'phone': phone, 'code': code},
    );
    final authModel = AuthModel.fromJson(response.data);
    return authModel;
  }
}
