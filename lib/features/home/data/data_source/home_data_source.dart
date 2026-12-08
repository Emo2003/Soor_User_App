import 'package:soor_app/features/home/data/models/slides_model/SlidesModel.dart';

import '../../../services/data/models/ServicesModel.dart';

abstract class HomeDataSource {
  Future<SlidesModel> getSlides();

  Future<ServicesModel> getHomeServices({required num? page});
}
