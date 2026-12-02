class ServicesEntity {
  int? id;
  int? sliderId;
  String? name;
  String? serviceName;
  String? nameAr;
  String? nameEn;
  String? description;
  String? serviceDescription;
  String? descriptionAr;
  String? descriptionEn;
  num? price;
  num? servicePrice;
  num? hourlyRate;
  num? overtimeHourlyRate;
  int? minHours;
  int? minGuards;
  dynamic fixedDuration;
  bool? isDurationLocked;
  dynamic icon;
  dynamic imageUrl;
  dynamic iconUrl;
  bool? isActive;
  bool? serviceIsActive;
  bool? showInHome;
  int? order;
  int? serviceOrder;
  String? currency;

  ServicesEntity({
    this.id,
    this.sliderId,
    this.name,
    this.serviceName,
    this.nameAr,
    this.nameEn,
    this.description,
    this.serviceDescription,
    this.descriptionAr,
    this.descriptionEn,
    this.price,
    this.servicePrice,
    this.hourlyRate,
    this.overtimeHourlyRate,
    this.minHours,
    this.minGuards,
    this.fixedDuration,
    this.isDurationLocked,
    this.icon,
    this.imageUrl,
    this.iconUrl,
    this.isActive,
    this.serviceIsActive,
    this.showInHome,
    this.order,
    this.serviceOrder,
    this.currency,
  });
}