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
import 'package:practice_9/data/algorithms_repository.dart' as _i484;
import 'package:practice_9/data/database/app_database.dart' as _i131;
import 'package:practice_9/data/drift_algorithms_repository.dart' as _i394;
import 'package:practice_9/pages/home/bloc/home_bloc.dart' as _i437;
import 'package:practice_9/theme/theme_cubit.dart' as _i730;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i730.ThemeCubit>(() => _i730.ThemeCubit());
    gh.lazySingleton<_i131.AppDatabase>(() => _i131.AppDatabase());
    gh.lazySingleton<_i484.AlgorithmsRepository>(
      () => _i394.DriftAlgorithmsRepository(gh<_i131.AppDatabase>()),
    );
    gh.factory<_i437.HomeBloc>(
      () => _i437.HomeBloc(gh<_i484.AlgorithmsRepository>()),
    );
    return this;
  }
}
