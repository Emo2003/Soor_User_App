import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/use_cases/services_use_case.dart';
import 'package:soor_app/features/home/domain/use_cases/slides_use_case.dart';
import 'package:soor_app/features/home/presentation/view_model/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final ServicesUseCase servicesUseCase;
  final SlidesUseCase slidesUseCase;

  HomeCubit(this.servicesUseCase, this.slidesUseCase) : super(HomeInitial());

  Future<void> getHomeServices({required num? page}) async {
    emit(HomeServicesLoading());
    final result = await servicesUseCase.call(page: page);
    result.fold(
      (failure) => emit(HomeServicesError(failure.message)),
      (homeSlidesEntity) => emit(HomeServicesSuccess(homeSlidesEntity.data!)),
    );
  }

  Future<void> getHomeSlides() async {
    emit(HomeSlidesLoading());
    final result = await slidesUseCase.call();
    result.fold(
      (failure) => emit(HomeSlidesError(failure.message)),
      (homeSlidesEntity) =>
          emit(HomeSlidesSuccess(homeSlidesEntity.slidesData!)),
    );
  }
}
