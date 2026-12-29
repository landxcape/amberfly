import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/repositories/categories_repository.dart';

class UpdateCategoryUseCase {
  const UpdateCategoryUseCase(this._repository);

  final CategoriesRepository _repository;

  Future<Result<({CategoryEntity category, bool syncedRemote})>> call({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    bool syncRemote = true,
  }) {
    return _repository.updateCategory(
      id: id,
      name: name,
      color: color,
      notes: notes,
      iconKey: iconKey,
      syncRemote: syncRemote,
    );
  }
}
