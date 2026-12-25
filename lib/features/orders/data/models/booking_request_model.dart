class BookingRequestModel {
  final String serviceId;
  final String lat;
  final String long;
  final String areaName;
  final String buildingName;
  final String floor;
  final String addressDetails;
  final String city;
  final String region;
  final String street;
  final String startDatetime;
  final String durationHours;
  final String guardsCount;
  final String dressType;
  final String language;
  final String hasCoordinator;
  final String coordinatorName;
  final String coordinatorPhone;
  final String additionalNotes;
  final String paymentMethod;

  BookingRequestModel({
    required this.serviceId,
    required this.lat,
    required this.long,
    required this.areaName,
    required this.buildingName,
    required this.floor,
    required this.addressDetails,
    required this.city,
    required this.region,
    required this.street,
    required this.startDatetime,
    required this.durationHours,
    required this.guardsCount,
    required this.dressType,
    required this.language,
    required this.hasCoordinator,
    required this.coordinatorName,
    required this.coordinatorPhone,
    required this.additionalNotes,
    required this.paymentMethod,
  });

  factory BookingRequestModel.empty() {
    return BookingRequestModel(
      serviceId: '',
      lat: '',
      long: '',
      areaName: '',
      buildingName: '',
      floor: '',
      addressDetails: '',
      city: '',
      region: '',
      street: '',
      startDatetime: '',
      durationHours: '',
      guardsCount: '',
      dressType: '',
      language: '',
      hasCoordinator: '',
      coordinatorName: '',
      coordinatorPhone: '',
      additionalNotes: '',
      paymentMethod: '',
    );
  }

  BookingRequestModel copyWith({
    String? serviceId,
    String? lat,
    String? long,
    String? areaName,
    String? buildingName,
    String? floor,
    String? addressDetails,
    String? city,
    String? region,
    String? street,
    String? startDatetime,
    String? durationHours,
    String? guardsCount,
    String? dressType,
    String? language,
    String? hasCoordinator,
    String? coordinatorName,
    String? coordinatorPhone,
    String? additionalNotes,
    String? paymentMethod,
  }) {
    return BookingRequestModel(
      serviceId: serviceId ?? this.serviceId,
      lat: lat ?? this.lat,
      long: long ?? this.long,
      areaName: areaName ?? this.areaName,
      buildingName: buildingName ?? this.buildingName,
      floor: floor ?? this.floor,
      addressDetails: addressDetails ?? this.addressDetails,
      city: city ?? this.city,
      region: region ?? this.region,
      street: street ?? this.street,
      startDatetime: startDatetime ?? this.startDatetime,
      durationHours: durationHours ?? this.durationHours,
      guardsCount: guardsCount ?? this.guardsCount,
      dressType: dressType ?? this.dressType,
      language: language ?? this.language,
      hasCoordinator: hasCoordinator ?? this.hasCoordinator,
      coordinatorName: coordinatorName ?? this.coordinatorName,
      coordinatorPhone: coordinatorPhone ?? this.coordinatorPhone,
      additionalNotes: additionalNotes ?? this.additionalNotes,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'lat': lat,
      'long': long,
      'area_name': areaName,
      'building_name': buildingName,
      'floor': floor,
      'address_details': addressDetails,
      'city': city,
      'region': region,
      'street': street,
      'start_datetime': startDatetime,
      'duration_hours': durationHours,
      'guards_count': guardsCount,
      'dress_type': dressType,
      'language': language,
      'has_coordinator': hasCoordinator,
      'coordinator_name': coordinatorName,
      'coordinator_phone': coordinatorPhone,
      'additional_notes': additionalNotes,
      'payment_method': paymentMethod,
    };
  }
}
