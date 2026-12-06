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
import 'package:practice_8/data/algorithms_repository.dart' as _i842;
import 'package:practice_8/data/database/app_database.dart' as _i661;
import 'package:practice_8/data/drift_algorithms_repository.dart' as _i507;
import 'package:practice_8/pages/home/bloc/home_bloc.dart' as _i401;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i661.AppDatabase>(() => _i661.AppDatabase());
    gh.lazySingleton<_i842.AlgorithmsRepository>(
      () => _i507.DriftAlgorithmsRepository(gh<_i661.AppDatabase>()),
    );
    gh.factory<_i401.HomeBloc>(
      () => _i401.HomeBloc(gh<_i842.AlgorithmsRepository>()),
    );
    return this;
  }
}
