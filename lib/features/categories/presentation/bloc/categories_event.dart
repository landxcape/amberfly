import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_event.freezed.dart';

@freezed
sealed class CategoriesEvent with _$CategoriesEvent {
  const factory CategoriesEvent.started() = CategoriesStarted;
  const factory CategoriesEvent.refreshed() = CategoriesRefreshed;
  const factory CategoriesEvent.created({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) = CategoriesCreated;
  const factory CategoriesEvent.updated({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    @Default(true) bool syncRemote,
  }) = CategoriesUpdated;
}
