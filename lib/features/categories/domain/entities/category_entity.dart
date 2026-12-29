import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_entity.freezed.dart';

@freezed
abstract class CategoryEntity with _$CategoryEntity {
  const factory CategoryEntity({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    String? updatedAt,
    @Default(false) bool isPendingSync,
    @Default(false) bool usedForExpense,
    @Default(false) bool usedForIncome,
    @Default(false) bool usedForTransfer,
  }) = _CategoryEntity;
}
