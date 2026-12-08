import 'package:soor_app/features/booking/domain/entities/rating/rating_data_entity.dart';

class RatingData extends RatingDataEntity {
  RatingData({super.ratingData});

  RatingData.fromJson(dynamic json) {
    if (json['rating_data'] != null) {
      ratingData = [];
      json['rating_data'].forEach((v) {
        ratingData?.add(RatingData.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (ratingData != null) {
      map['rating_data'] = ratingData
          ?.map((v) => (v as RatingData).toJson())
          .toList();
    }
    return map;
  }
}
