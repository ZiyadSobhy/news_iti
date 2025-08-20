// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../presentation/data/data_source/remote_data_source/sources/sources_api_data-source.dart'
    as _i47;
import '../presentation/data/data_source/remote_data_source/sources/sources_remote_data_source.dart'
    as _i850;
import '../presentation/data/data_source/remote_data_source/top_headlines/top_headlines_api_data_source.dart'
    as _i690;
import '../presentation/data/data_source/remote_data_source/top_headlines/top_headlines_remote_data_source.dart'
    as _i492;
import '../presentation/data/repositories/sources/source_repositories.dart'
    as _i951;
import '../presentation/data/repositories/sources/source_repositories_imp.dart'
    as _i584;
import '../presentation/data/repositories/top_headlines/top_headlines_repositories.dart'
    as _i233;
import '../presentation/data/repositories/top_headlines/top_headlines_repositories_imp.dart'
    as _i59;
import '../presentation/domain/use_case/sources/source_use_case.dart' as _i512;
import '../presentation/domain/use_case/top_headlines/top_headlines_use_case.dart'
    as _i170;
import '../presentation/presenation/view_model/source/source_view_model.dart'
    as _i776;
import '../presentation/presenation/view_model/top_headlines/top_headlines_view_model.dart'
    as _i1043;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i850.SourceRemoteDataSource>(() => _i47.SourceApiDataSource());
    gh.factory<_i951.SourceRepositories>(
      () => _i584.SourceRepositoriesImp(
        sourceRemoteDataSource: gh<_i850.SourceRemoteDataSource>(),
      ),
    );
    gh.factory<_i492.TopHeadlinesRemoteDataSource>(
      () => _i690.TopHeadlinesApiDataSource(),
    );
    gh.factory<_i512.SourceUseCase>(
      () => _i512.SourceUseCase(
        sourceRepositories: gh<_i951.SourceRepositories>(),
      ),
    );
    gh.factory<_i233.TopHeadlinesRepositories>(
      () => _i59.TopHeadlinesRepositoriesImp(
        remoteDataSource: gh<_i492.TopHeadlinesRemoteDataSource>(),
      ),
    );
    gh.factory<_i776.SourceCubit>(
      () => _i776.SourceCubit(gh<_i512.SourceUseCase>()),
    );
    gh.factory<_i170.TopHeadlinesUseCase>(
      () => _i170.TopHeadlinesUseCase(
        topHeadlinesRepositories: gh<_i233.TopHeadlinesRepositories>(),
      ),
    );
    gh.factory<_i1043.ToHeadlinesCubit>(
      () => _i1043.ToHeadlinesCubit(gh<_i170.TopHeadlinesUseCase>()),
    );
    return this;
  }
}
