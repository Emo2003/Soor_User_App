import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/auth/login/data/data_source/login_data_source.dart';
import 'package:soor_app/features/auth/login/data/models/AuthModel.dart';

@Injectable(as: LoginDataSource)
class LoginDataSourceImp implements LoginDataSource {
  NetworkService networkService;

  LoginDataSourceImp({required this.networkService});

  @override
  Future<AuthModel> login({
    required String phone,
    required String password,
    required String oneSignalId,
  }) async {
    final response = await networkService.dio.post(
      Constant.loginPath,
      data: {
        "phone": phone,
        "password": password,
        "one_signal_id": oneSignalId,
      },
    );
    final loginModel = AuthModel.fromJson(response.data);
    return loginModel;
  }
}
