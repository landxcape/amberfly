import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/usecases/create_category_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/refresh_categories_usecase.dart';
import 'package:amberfly/features/categories/domain/usecases/update_category_usecase.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_event.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc(
    this._getCategories,
    this._refreshCategories,
    this._createCategory,
    this._updateCategory,
  ) : super(const CategoriesState.initial()) {
    on<CategoriesStarted>(_onStarted);
    on<CategoriesRefreshed>(_onRefreshed);
    on<CategoriesCreated>(_onCreated);
    on<CategoriesUpdated>(_onUpdated);
  }

  final GetCategoriesUseCase _getCategories;
  final RefreshCategoriesUseCase _refreshCategories;
  final CreateCategoryUseCase _createCategory;
  final UpdateCategoryUseCase _updateCategory;

  Future<void> _onStarted(
    CategoriesStarted event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(const CategoriesState.loading());
    final result = await _getCategories();
    result.fold(
      (error) => emit(CategoriesState.error(error)),
      (categories) => emit(CategoriesState.loaded(categories: categories)),
    );
  }

  Future<void> _onRefreshed(
    CategoriesRefreshed event,
    Emitter<CategoriesState> emit,
  ) async {
    final current = state;
    if (current is CategoriesLoaded) {
      emit(current.copyWith(isRefreshing: true, errorMessage: null));
    } else {
      emit(const CategoriesState.loading());
    }

    final result = await _refreshCategories();
    result.fold(
      (error) {
        if (current is CategoriesLoaded) {
          emit(
            current.copyWith(
              isRefreshing: false,
              isOffline: error.isOfflineOrTransient,
              errorMessage: error.isOfflineOrTransient ? null : error.displayMessage,
            ),
          );
        } else {
          emit(CategoriesState.error(error));
        }
      },
      (categories) => emit(
        CategoriesState.loaded(
          categories: categories,
          isRefreshing: false,
          isOffline: false,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _onCreated(
    CategoriesCreated event,
    Emitter<CategoriesState> emit,
  ) async {
    final current = state;
    if (current is CategoriesLoaded) {
      emit(current.copyWith(isCreating: true, errorMessage: null));
    }

    final result = await _createCategory(
      name: event.name,
      color: event.color,
      notes: event.notes,
      iconKey: event.iconKey,
    );

    result.fold(
      (error) {
        if (current is CategoriesLoaded) {
          emit(
            current.copyWith(
              isCreating: false,
              errorMessage: error.displayMessage,
            ),
          );
        } else {
          emit(CategoriesState.error(error));
        }
      },
      (created) {
        final existing = current is CategoriesLoaded ? current.categories : const <CategoryEntity>[];
        final updated = <CategoryEntity>[
          ...existing.where((c) => c.id != created.id),
          created,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

        emit(
          CategoriesState.loaded(
            categories: updated,
            isCreating: false,
            isOffline: current is CategoriesLoaded ? current.isOffline : created.isPendingSync,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _onUpdated(
    CategoriesUpdated event,
    Emitter<CategoriesState> emit,
  ) async {
    final current = state;
    if (current is CategoriesLoaded) {
      emit(current.copyWith(isCreating: true, errorMessage: null));
    }

    final result = await _updateCategory(
      id: event.id,
      name: event.name,
      color: event.color,
      notes: event.notes,
      iconKey: event.iconKey,
      syncRemote: event.syncRemote,
    );

    result.fold(
      (error) {
        if (current is CategoriesLoaded) {
          emit(
            current.copyWith(
              isCreating: false,
              errorMessage: error.displayMessage,
            ),
          );
        } else {
          emit(CategoriesState.error(error));
        }
      },
      (outcome) {
        final existing = current is CategoriesLoaded ? current.categories : const <CategoryEntity>[];
        final prevTick = current is CategoriesLoaded ? current.feedbackTick : 0;
        final updated = <CategoryEntity>[
          ...existing.where((c) => c.id != outcome.category.id),
          outcome.category,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

        final feedbackKey = !event.syncRemote || outcome.syncedRemote
            ? 'categories.updated_online'
            : 'categories.updated_offline';

        emit(
          CategoriesState.loaded(
            categories: updated,
            isCreating: false,
            isOffline: current is CategoriesLoaded
                ? (event.syncRemote ? !outcome.syncedRemote : current.isOffline)
                : !outcome.syncedRemote,
            errorMessage: null,
            feedbackKey: feedbackKey,
            feedbackTick: prevTick + 1,
          ),
        );
      },
    );
  }
}
