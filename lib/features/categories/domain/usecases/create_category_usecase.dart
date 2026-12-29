import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/repositories/categories_repository.dart';

class CreateCategoryUseCase {
  const CreateCategoryUseCase(this._repository);

  final CategoriesRepository _repository;

  Future<Result<CategoryEntity>> call({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) {
    return _repository.createCategory(
      name: name,
      color: color,
      notes: notes,
      iconKey: iconKey,
    );
  }
}
