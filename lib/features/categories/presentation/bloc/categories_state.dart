import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_state.freezed.dart';

@freezed
sealed class CategoriesState with _$CategoriesState {
  const factory CategoriesState.initial() = CategoriesInitial;
  const factory CategoriesState.loading() = CategoriesLoading;
  const factory CategoriesState.loaded({
    required List<CategoryEntity> categories,
    @Default(false) bool isRefreshing,
    @Default(false) bool isCreating,
    @Default(false) bool isOffline,
    String? errorMessage,
    String? feedbackKey,
    @Default(0) int feedbackTick,
  }) = CategoriesLoaded;
  const factory CategoriesState.error(AppError error) = CategoriesError;
}
