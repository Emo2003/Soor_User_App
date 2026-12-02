import '../../../domain/entities/services_entities/services_entity.dart';

class ServicesData extends ServicesEntity {
  ServicesData({
    super.id,
    super.sliderId,
    super.name,
    super.serviceName,
    super.nameAr,
    super.nameEn,
    super.description,
    super.serviceDescription,
    super.descriptionAr,
    super.descriptionEn,
    super.price,
    super.servicePrice,
    super.hourlyRate,
    super.overtimeHourlyRate,
    super.minHours,
    super.minGuards,
    super.fixedDuration,
    super.isDurationLocked,
    super.icon,
    super.imageUrl,
    super.iconUrl,
    super.isActive,
    super.serviceIsActive,
    super.showInHome,
    super.order,
    super.serviceOrder,
    super.currency,
  });

  ServicesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sliderId = json['slider_id'];
    name = json['name'];
    serviceName = json['service_name'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    description = json['description'];
    serviceDescription = json['service_description'];
    descriptionAr = json['description_ar'];
    descriptionEn = json['description_en'];
    price = json['price'];
    servicePrice = json['service_price'];
    hourlyRate = json['hourly_rate'];
    overtimeHourlyRate = json['overtime_hourly_rate'];
    minHours = json['min_hours'];
    minGuards = json['min_guards'];
    fixedDuration = json['fixed_duration'];
    isDurationLocked = json['is_duration_locked'];
    icon = json['icon'];
    imageUrl = json['image_url'];
    iconUrl = json['icon_url'];
    isActive = json['is_active'];
    serviceIsActive = json['service_is_active'];
    showInHome = json['show_in_home'];
    order = json['order'];
    serviceOrder = json['service_order'];
    currency = json['currency'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slider_id': sliderId,
      'name': name,
      'service_name': serviceName,
      'name_ar': nameAr,
      'name_en': nameEn,
      'description': description,
      'service_description': serviceDescription,
      'description_ar': descriptionAr,
      'description_en': descriptionEn,
      'price': price,
      'service_price': servicePrice,
      'hourly_rate': hourlyRate,
      'overtime_hourly_rate': overtimeHourlyRate,
      'min_hours': minHours,
      'min_guards': minGuards,
      'fixed_duration': fixedDuration,
      'is_duration_locked': isDurationLocked,
      'icon': icon,
      'image_url': imageUrl,
      'icon_url': iconUrl,
      'is_active': isActive,
      'service_is_active': serviceIsActive,
      'show_in_home': showInHome,
      'order': order,
      'service_order': serviceOrder,
      'currency': currency,
    };
  }
}