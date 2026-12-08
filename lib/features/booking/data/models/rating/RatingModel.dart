import 'RatingData.dart';

import 'package:soor_app/features/booking/domain/entities/rating/rating_entity.dart';

class RatingModel extends RatingEntity {
  RatingModel({super.status, super.message, super.ratingData});

  RatingModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    ratingData = json['rating_data'] != null
        ? RatingData.fromJson(json['rating_data'])
        : null;
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (ratingData != null) {
      map['rating_data'] = (ratingData as RatingData).toJson();
    }
    return map;
  }
}
