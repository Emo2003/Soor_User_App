import '../../domain/entities/services_entities/services_entity.dart';
import '../../domain/entities/slides_enities/slides_entity.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

//home services
class HomeServicesLoading extends HomeState {}

class HomeServicesSuccess extends HomeState {
  final List<ServicesEntity> data;

  HomeServicesSuccess(this.data);
}

class HomeServicesError extends HomeState {
  final String message;

  HomeServicesError(this.message);
}

//home slides
class HomeSlidesLoading extends HomeState {}

class HomeSlidesSuccess extends HomeState {
  final List<SlidesEntity> data;

  HomeSlidesSuccess(this.data);
}

class HomeSlidesError extends HomeState {
  final String message;

  HomeSlidesError(this.message);
}
