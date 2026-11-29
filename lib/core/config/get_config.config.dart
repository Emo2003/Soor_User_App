// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:soor_app/core/network/network_services.dart' as _i539;
import 'package:soor_app/features/auth/login/data/data_source/login_data_source.dart'
    as _i625;
import 'package:soor_app/features/auth/login/data/data_source/login_data_source_imp.dart'
    as _i567;
import 'package:soor_app/features/auth/login/data/repository/login_repo_imp.dart'
    as _i105;
import 'package:soor_app/features/auth/login/domain/repository/login_repo.dart'
    as _i807;
import 'package:soor_app/features/auth/login/domain/use_cases/login_use_case.dart'
    as _i571;
import 'package:soor_app/features/auth/login/presentation/view_model/login_cubit.dart'
    as _i712;
import 'package:soor_app/features/auth/register/data/data_source/register_data_source.dart'
    as _i213;
import 'package:soor_app/features/auth/register/data/data_source/register_data_source_imp.dart'
    as _i976;
import 'package:soor_app/features/auth/register/data/repository/register_repo_imp.dart'
    as _i100;
import 'package:soor_app/features/auth/register/domain/repository/register_repo.dart'
    as _i866;
import 'package:soor_app/features/auth/register/domain/use_cases/register_use_case.dart'
    as _i791;
import 'package:soor_app/features/auth/register/presentation/view_model/register_cubit.dart'
    as _i514;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i539.NetworkService>(() => _i539.NetworkService());
    gh.factory<_i625.LoginDataSource>(
      () =>
          _i567.LoginDataSourceImp(networkService: gh<_i539.NetworkService>()),
    );
    gh.factory<_i213.RegisterDataSource>(
      () => _i976.RegisterDataSourceImp(
        networkService: gh<_i539.NetworkService>(),
      ),
    );
    gh.factory<_i866.RegisterRepo>(
      () => _i100.RegisterRepoImp(
        registerDataSource: gh<_i213.RegisterDataSource>(),
      ),
    );
    gh.factory<_i807.LoginRepo>(
      () => _i105.LoginRepoImp(loginDataSource: gh<_i625.LoginDataSource>()),
    );
    gh.factory<_i571.LoginUseCase>(
      () => _i571.LoginUseCase(loginRepo: gh<_i807.LoginRepo>()),
    );
    gh.factory<_i791.RegisterUseCase>(
      () => _i791.RegisterUseCase(registerRepo: gh<_i866.RegisterRepo>()),
    );
    gh.factory<_i514.RegisterCubit>(
      () => _i514.RegisterCubit(registerRepo: gh<_i866.RegisterRepo>()),
    );
    gh.factory<_i712.LoginCubit>(
      () => _i712.LoginCubit(loginUseCase: gh<_i571.LoginUseCase>()),
    );
    return this;
  }
}
