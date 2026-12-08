import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/home/data/data_source/home_data_source.dart';
import 'package:soor_app/features/home/data/models/slides_model/SlidesModel.dart';

import '../../../services/data/models/ServicesModel.dart';

@Injectable(as: HomeDataSource)
class HomeDataSourceImp implements HomeDataSource {
  NetworkService networkService;

  HomeDataSourceImp({required this.networkService});

  @override
  Future<ServicesModel> getHomeServices({required num? page}) async {
    final response = await networkService.dio.get(
      '${Constant.homeServices}?per_page=${page ?? 1}',
    );
    return ServicesModel.fromJson(response.data);
  }

  @override
  Future<SlidesModel> getSlides() async {
    final response = await networkService.dio.get(Constant.homeSlides);
    return SlidesModel.fromJson(response.data);
  }
}
