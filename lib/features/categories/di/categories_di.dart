import 'package:amberfly/features/categories/data/data_sources/local_data_sources/categories_local_data_source.dart';
import 'package:amberfly/features/categories/data/data_sources/remote_data_sources/categories_remote_data_source.dart';
import 'package:amberfly/features/categories/data/repositories/categories_repository_impl.dart';
import 'package:amberfly/features/categories/domain/repositories/categories_repository.dart';
import 'package:amberfly/features/categories/domain/usecases/create_category_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/refresh_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/update_category_usecase.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_bloc.dart';
import 'package:get_it/get_it.dart';

class CategoriesDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<CategoriesRemoteDataSource>(
      () => CategoriesRemoteDataSourceImpl(
        sl(),
      ),
    );
    sl.registerLazySingleton<CategoriesLocalDataSource>(
      () => CategoriesLocalDataSourceImpl(
        sl(),
        sl(),
      ),
    );

    sl.registerLazySingleton<CategoriesRepository>(
      () => CategoriesRepositoryImpl(
        sl(),
        sl(),
        sl(),
      ),
    );

    sl.registerLazySingleton<GetCategoriesUseCase>(
      () => GetCategoriesUseCase(sl()),
    );
    sl.registerLazySingleton<RefreshCategoriesUseCase>(
      () => RefreshCategoriesUseCase(sl()),
    );
    sl.registerLazySingleton<CreateCategoryUseCase>(
      () => CreateCategoryUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateCategoryUseCase>(
      () => UpdateCategoryUseCase(sl()),
    );

    sl.registerFactory(
      () => CategoriesBloc(
        sl(),
        sl(),
        sl(),
        sl(),
      ),
    );
  }
}
