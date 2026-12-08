import 'package:soor_app/features/services/data/models/ServicesModel.dart';

abstract class ServicesDataSource {
  Future<ServicesModel> getAllServices({required num? page});
}
