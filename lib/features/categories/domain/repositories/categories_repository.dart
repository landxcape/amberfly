import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';

abstract interface class CategoriesRepository {
  Future<Result<List<CategoryEntity>>> getCategories();
  Future<Result<List<CategoryEntity>>> refreshCategories();
  Future<Result<CategoryEntity>> createCategory({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  });
  Future<Result<({CategoryEntity category, bool syncedRemote})>> updateCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    bool syncRemote = true,
  });
}
