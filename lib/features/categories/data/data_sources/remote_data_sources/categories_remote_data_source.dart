import 'package:amberfly/core/network/firefly_api_service.dart';

abstract interface class CategoriesRemoteDataSource {
  Future<List<Map<String, dynamic>>> fetchAllCategories();
  Future<Map<String, dynamic>> createCategory({
    required String name,
    String? color,
    String? notes,
  });
  Future<Map<String, dynamic>> updateCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
  });
}

class CategoriesRemoteDataSourceImpl implements CategoriesRemoteDataSource {
  const CategoriesRemoteDataSourceImpl(this._api);

  final FireflyApiService _api;

  static const int _pageSize = 100;
  static const int _maxPages = 50;

  @override
  Future<List<Map<String, dynamic>>> fetchAllCategories() async {
    final results = <Map<String, dynamic>>[];
    var page = 1;
    var totalPages = 1;

    while (page <= totalPages && page <= _maxPages) {
      final response = asJsonMap(
        await _api.getCategories(
          page: page,
          limit: _pageSize,
        ),
      );

      final data = response['data'];
      if (data is List) {
        for (final item in data) {
          if (item is Map<String, dynamic>) {
            results.add(item);
          } else if (item is Map) {
            results.add(Map<String, dynamic>.from(item));
          }
        }
      }

      final meta = response['meta'];
      if (meta is Map) {
        final pagination = meta['pagination'];
        if (pagination is Map) {
          final rawTotalPages = pagination['total_pages'];
          if (rawTotalPages is int) {
            totalPages = rawTotalPages;
          } else if (rawTotalPages is String) {
            totalPages = int.tryParse(rawTotalPages) ?? page;
          }
        }
      }

      page += 1;
    }

    return results;
  }

  @override
  Future<Map<String, dynamic>> createCategory({
    required String name,
    String? color,
    String? notes,
  }) async {
    final body = <String, dynamic>{
      'name': name.trim(),
      if (color != null && color.trim().isNotEmpty) 'color': color.trim().replaceAll('#', ''),
      if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
    };

    final response = asJsonMap(await _api.createCategory(body));
    final data = response['data'];
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return response;
  }

  @override
  Future<Map<String, dynamic>> updateCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
  }) async {
    // Firefly III has no icon field; never send local-only iconKey.
    final body = <String, dynamic>{
      'name': name.trim(),
      'color': color != null && color.trim().isNotEmpty
          ? color.trim().replaceAll('#', '')
          : null,
      'notes': notes != null && notes.trim().isNotEmpty ? notes.trim() : null,
    };

    final response = asJsonMap(await _api.updateCategory(id, body));
    final data = response['data'];
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return response;
  }
}
