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
import 'package:sorting_algorithms/data/algorithm_database.dart' as _i601;
import 'package:sorting_algorithms/data/algorithms_repository.dart' as _i61;
import 'package:sorting_algorithms/pages/home/bloc/algorithms_bloc.dart'
    as _i569;
import 'package:sorting_algorithms/theme/theme_cubit.dart' as _i1003;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i1003.ThemeCubit>(() => _i1003.ThemeCubit());
    gh.lazySingleton<_i601.AppDatabase>(() => _i601.AppDatabase());
    gh.lazySingleton<_i61.AlgorithmsRepository>(
      () => _i61.AlgorithmsRepository(gh<_i601.AppDatabase>()),
    );
    gh.factory<_i569.AlgorithmsBloc>(
      () => _i569.AlgorithmsBloc(gh<_i61.AlgorithmsRepository>()),
    );
    return this;
  }
}
