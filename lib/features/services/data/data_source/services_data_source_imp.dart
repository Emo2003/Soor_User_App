import 'package:injectable/injectable.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/services/data/data_source/services_data_source.dart';
import 'package:soor_app/features/services/data/models/ServicesModel.dart';

import '../../../../core/const/constant.dart';

@Injectable(as: ServicesDataSource)
class ServicesDataSourceImp implements ServicesDataSource {
  NetworkService networkService;

  ServicesDataSourceImp({required this.networkService});

  @override
  Future<ServicesModel> getAllServices({required num? page}) async {
    final response = await networkService.dio.get(
      "${Constant.homeServices}?page=$page",
    );
    return ServicesModel.fromJson(response.data);
  }
}
