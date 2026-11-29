import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/auth/login/data/models/AuthModel.dart';
import 'package:soor_app/features/auth/register/data/data_source/register_data_source.dart';

@Injectable(as: RegisterDataSource)
class RegisterDataSourceImp implements RegisterDataSource {
  NetworkService networkService;

  RegisterDataSourceImp({required this.networkService});

  @override
  Future<AuthModel> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String oneSignalId,
    required String confirmPassword,
    required String userType,
    required int termAccepted,
  }) async {
    final response = await networkService.dio.post(
      Constant.registerPath,
      data: {
        "name": name,
        "phone": phone,
        "email": email,
        "password": password,
        "one_signal_id": oneSignalId,
        "password_confirmation": confirmPassword,
        "user_type": userType,
        "terms_accepted": termAccepted,
      },
    );
    final registerModel = AuthModel.fromJson(response.data);
    return registerModel;
  }
}
