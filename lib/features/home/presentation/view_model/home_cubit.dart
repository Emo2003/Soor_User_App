
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/use_cases/services_use_case.dart';
import 'package:soor_app/features/home/domain/use_cases/slides_use_case.dart';
import 'package:soor_app/features/home/presentation/view_model/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final ServicesUseCase servicesUseCase;
  final SlidesUseCase slidesUseCase;

  HomeCubit(this.servicesUseCase, this.slidesUseCase)
      : super(const HomeState());

  num? page = 5;

  Future<void> getHomeServices() async {
    emit(state.copyWith(
      servicesStatus: HomeStatus.loading,
      servicesError: null,
    ));

    final result = await servicesUseCase.call(page: page);

    result.fold(
          (failure) {
        emit(state.copyWith(
          servicesStatus: HomeStatus.error,
          servicesError: failure.message,
        ));
      },
          (response) {
        emit(state.copyWith(
          servicesStatus: HomeStatus.success,
          servicesData: response.data ?? [],
          servicesError: null,
        ));
      },
    );
  }

  Future<void> getHomeSlides() async {
    emit(state.copyWith(
      slidesStatus: HomeStatus.loading,
      slidesError: null,
    ));

    final result = await slidesUseCase.call();

    result.fold(
          (failure) {
        emit(state.copyWith(
          slidesStatus: HomeStatus.error,
          slidesError: failure.message,
        ));
      },
          (response) {
        emit(state.copyWith(
          slidesStatus: HomeStatus.success,
          slidesData: response.slidesData ?? [],
          slidesError: null,
        ));
      },
    );
  }
}
