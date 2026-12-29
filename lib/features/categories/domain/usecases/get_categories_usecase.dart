import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/repositories/categories_repository.dart';

class GetCategoriesUseCase {
  const GetCategoriesUseCase(this._repository);

  final CategoriesRepository _repository;

  Future<Result<List<CategoryEntity>>> call() => _repository.getCategories();
}
