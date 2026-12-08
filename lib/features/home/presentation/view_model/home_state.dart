
import '../../../services/domain/entities/service_entity.dart';
import '../../domain/entities/slides_enities/slides_entity.dart';

enum HomeStatus {
  initial,
  loading,
  success,
  error,
}

class HomeState {
  final HomeStatus slidesStatus;
  final List<SlidesEntity> slidesData;
  final String? slidesError;

  final HomeStatus servicesStatus;
  final List<ServiceEntity> servicesData;
  final String? servicesError;

  const HomeState({
    this.slidesStatus = HomeStatus.initial,
    this.slidesData = const [],
    this.slidesError,
    this.servicesStatus = HomeStatus.initial,
    this.servicesData = const [],
    this.servicesError,
  });

  HomeState copyWith({
    HomeStatus? slidesStatus,
    List<SlidesEntity>? slidesData,
    String? slidesError,
    HomeStatus? servicesStatus,
    List<ServiceEntity>? servicesData,
    String? servicesError,
  }) {
    return HomeState(
      slidesStatus: slidesStatus ?? this.slidesStatus,
      slidesData: slidesData ?? this.slidesData,
      slidesError: slidesError,
      servicesStatus: servicesStatus ?? this.servicesStatus,
      servicesData: servicesData ?? this.servicesData,
      servicesError: servicesError,
    );
  }
}
