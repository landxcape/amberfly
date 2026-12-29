import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/usecases/create_category_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/refresh_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/update_category_usecase.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_bloc.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_event.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCategoriesUseCase extends Mock implements GetCategoriesUseCase {}

class _MockRefreshCategoriesUseCase extends Mock implements RefreshCategoriesUseCase {}

class _MockCreateCategoryUseCase extends Mock implements CreateCategoryUseCase {}

class _MockUpdateCategoryUseCase extends Mock implements UpdateCategoryUseCase {}

void main() {
  late _MockGetCategoriesUseCase getCategories;
  late _MockRefreshCategoriesUseCase refreshCategories;
  late _MockCreateCategoryUseCase createCategory;
  late _MockUpdateCategoryUseCase updateCategory;

  const groceries = CategoryEntity(id: '1', name: 'Groceries', color: '7BA88E');
  const coffee = CategoryEntity(
    id: '2',
    name: 'Coffee',
    color: 'DE9E62',
    iconKey: 'local_cafe',
    isPendingSync: true,
  );

  setUp(() {
    getCategories = _MockGetCategoriesUseCase();
    refreshCategories = _MockRefreshCategoriesUseCase();
    createCategory = _MockCreateCategoryUseCase();
    updateCategory = _MockUpdateCategoryUseCase();
  });

  CategoriesBloc buildBloc() => CategoriesBloc(
        getCategories,
        refreshCategories,
        createCategory,
        updateCategory,
      );

  group('CategoriesBloc', () {
    blocTest<CategoriesBloc, CategoriesState>(
      'emits [loading, loaded] on started success',
      build: () {
        when(() => getCategories()).thenAnswer((_) async => const Right([groceries]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const CategoriesEvent.started()),
      expect: () => [
        const CategoriesState.loading(),
        const CategoriesState.loaded(categories: [groceries]),
      ],
    );

    blocTest<CategoriesBloc, CategoriesState>(
      'emits [loading, error] on started failure',
      build: () {
        when(() => getCategories()).thenAnswer(
          (_) async => const Left(AppError.storage('DB error')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const CategoriesEvent.started()),
      expect: () => [
        const CategoriesState.loading(),
        const CategoriesState.error(AppError.storage('DB error')),
      ],
    );

    blocTest<CategoriesBloc, CategoriesState>(
      'sets isOffline and keeps cached list when refresh fails offline',
      build: () {
        when(() => refreshCategories()).thenAnswer(
          (_) async => const Left(AppError.network('Offline')),
        );
        return buildBloc();
      },
      seed: () => const CategoriesState.loaded(categories: [groceries]),
      act: (bloc) => bloc.add(const CategoriesEvent.refreshed()),
      expect: () => [
        const CategoriesState.loaded(categories: [groceries], isRefreshing: true),
        const CategoriesState.loaded(categories: [groceries], isRefreshing: false, isOffline: true),
      ],
    );

    blocTest<CategoriesBloc, CategoriesState>(
      'inserts created category sorted by name with iconKey',
      build: () {
        when(
          () => createCategory(
            name: 'Coffee',
            color: 'DE9E62',
            notes: null,
            iconKey: 'local_cafe',
          ),
        ).thenAnswer((_) async => const Right(coffee));
        return buildBloc();
      },
      seed: () => const CategoriesState.loaded(categories: [groceries]),
      act: (bloc) => bloc.add(
        const CategoriesEvent.created(
          name: 'Coffee',
          color: 'DE9E62',
          iconKey: 'local_cafe',
        ),
      ),
      expect: () => [
        const CategoriesState.loaded(categories: [groceries], isCreating: true),
        const CategoriesState.loaded(categories: [coffee, groceries], isCreating: false),
      ],
    );

    blocTest<CategoriesBloc, CategoriesState>(
      'updates category icon locally without remote sync and emits updated_online',
      build: () {
        when(
          () => updateCategory(
            id: '1',
            name: 'Groceries',
            color: '7BA88E',
            notes: null,
            iconKey: 'shopping_cart',
            syncRemote: false,
          ),
        ).thenAnswer(
          (_) async => Right((
            category: groceries.copyWith(iconKey: 'shopping_cart'),
            syncedRemote: false,
          )),
        );
        return buildBloc();
      },
      seed: () => const CategoriesState.loaded(categories: [groceries]),
      act: (bloc) => bloc.add(
        const CategoriesEvent.updated(
          id: '1',
          name: 'Groceries',
          color: '7BA88E',
          iconKey: 'shopping_cart',
          syncRemote: false,
        ),
      ),
      expect: () => [
        const CategoriesState.loaded(categories: [groceries], isCreating: true),
        CategoriesState.loaded(
          categories: [groceries.copyWith(iconKey: 'shopping_cart')],
          isCreating: false,
          feedbackKey: 'categories.updated_online',
          feedbackTick: 1,
        ),
      ],
    );

    blocTest<CategoriesBloc, CategoriesState>(
      'emits updated_offline when remote update cannot sync',
      build: () {
        when(
          () => updateCategory(
            id: '1',
            name: 'Market',
            color: '7BA88E',
            notes: null,
            iconKey: null,
            syncRemote: true,
          ),
        ).thenAnswer(
          (_) async => Right((
            category: groceries.copyWith(name: 'Market'),
            syncedRemote: false,
          )),
        );
        return buildBloc();
      },
      seed: () => const CategoriesState.loaded(categories: [groceries]),
      act: (bloc) => bloc.add(
        const CategoriesEvent.updated(
          id: '1',
          name: 'Market',
          color: '7BA88E',
          syncRemote: true,
        ),
      ),
      expect: () => [
        const CategoriesState.loaded(categories: [groceries], isCreating: true),
        CategoriesState.loaded(
          categories: [groceries.copyWith(name: 'Market')],
          isCreating: false,
          isOffline: true,
          feedbackKey: 'categories.updated_offline',
          feedbackTick: 1,
        ),
      ],
    );
  });
}
