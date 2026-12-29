import 'package:amberfly/core/network/firefly_api_service.dart';

abstract interface class AccountsRemoteDataSource {
  Future<List<Map<String, dynamic>>> fetchAllAccounts();
}

class AccountsRemoteDataSourceImpl implements AccountsRemoteDataSource {
  const AccountsRemoteDataSourceImpl(this._api);

  final FireflyApiService _api;

  static const int _pageSize = 100;
  static const int _maxPages = 50;

  @override
  Future<List<Map<String, dynamic>>> fetchAllAccounts() async {
    final results = <Map<String, dynamic>>[];
    var page = 1;
    var totalPages = 1;

    while (page <= totalPages && page <= _maxPages) {
      final response = asJsonMap(
        await _api.getAccounts(
          type: 'all',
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
}
