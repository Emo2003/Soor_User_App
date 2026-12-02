import 'package:soor_app/features/home/data/models/home_Services_model/HomeServicesModel.dart';
import 'package:soor_app/features/home/data/models/slides_model/SlidesModel.dart';

abstract class HomeDataSource {
  Future<SlidesModel> getSlides();

  Future<HomeServicesModel> getHomeServices({required num? page});
}
