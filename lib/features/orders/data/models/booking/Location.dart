import 'package:soor_app/features/orders/domain/entities/location_entity.dart';

class Location extends LocationEntity {
  Location({
    super.lat,
    super.long,
    super.areaName,
    super.buildingName,
    super.floor,
    super.addressDetails,
    super.city,
    super.region,
    super.street,
  });

  Location.fromJson(dynamic json) {
    lat = json['lat'];
    long = json['long'];
    areaName = json['area_name'];
    buildingName = json['building_name'];
    floor = json['floor'];
    addressDetails = json['address_details'];
    city = json['city'];
    region = json['region'];
    street = json['street'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lat'] = lat;
    map['long'] = long;
    map['area_name'] = areaName;
    map['building_name'] = buildingName;
    map['floor'] = floor;
    map['address_details'] = addressDetails;
    map['city'] = city;
    map['region'] = region;
    map['street'] = street;
    return map;
  }
}
