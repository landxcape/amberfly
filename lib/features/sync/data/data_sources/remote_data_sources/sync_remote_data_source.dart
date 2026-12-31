import 'dart:typed_data';

import 'package:amberfly/core/config/app_config.dart';
import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/network/api_endpoints.dart';
import 'package:amberfly/core/network/firefly_api_service.dart';
import 'package:dio/dio.dart';

abstract interface class SyncRemoteDataSource {
  Future<Map<String, dynamic>> getAbout({
    Duration timeout = AppConfig.probeTimeout,
  });

  Future<Map<String, dynamic>> searchTransactionsByExternalId(String externalId);

  Future<Map<String, dynamic>> getTransactionById(String remoteId);

  Future<Map<String, dynamic>> createTransaction(Map<String, dynamic> body);

  Future<Map<String, dynamic>> updateTransaction(
    String remoteId,
    Map<String, dynamic> body,
  );

  Future<void> deleteTransaction(String remoteId);

  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> body);

  Future<Map<String, dynamic>> updateCategory(
    String id,
    Map<String, dynamic> body,
  );

  Future<Map<String, dynamic>> getCurrencies({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getAccounts({
    String type = 'all',
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getCategories({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getBudgets({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
    String? start,
    String? end,
  });

  Future<Map<String, dynamic>> getBudgetLimits({
    required String start,
    required String end,
    int? page,
    int? limit,
  });

  Future<Map<String, dynamic>> getBills({
    String? start,
    String? end,
    int? page,
    int? limit,
  });

  Future<Map<String, dynamic>> getPiggyBanks({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getTags({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getLinkTypes({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getTransactionLinks({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> getAttachments({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  });

  Future<Map<String, dynamic>> createAttachment(Map<String, dynamic> body);

  Future<void> uploadAttachment(String remoteId, Uint8List bytes);

  Future<void> deleteAttachment(String remoteId);

  Future<Map<String, dynamic>> getTransactions({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
    String? start,
    String? end,
    String? type,
  });
}

class SyncRemoteDataSourceImpl implements SyncRemoteDataSource {
  const SyncRemoteDataSourceImpl(this._api, [this._dio]);

  final FireflyApiService _api;
  final Dio? _dio;

  @override
  Future<Map<String, dynamic>> getAbout({
    Duration timeout = AppConfig.probeTimeout,
  }) async {
    return asJsonMap(
      await _api.getAbout(
        options: Options(sendTimeout: timeout, receiveTimeout: timeout),
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> searchTransactionsByExternalId(String externalId) async {
    return asJsonMap(
      await _api.searchTransactions(
        query: 'external_id:"$externalId"',
        page: 1,
        limit: AppConstants.defaultPageLimit,
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> getTransactionById(String remoteId) async {
    return asJsonMap(await _api.getTransactionById(remoteId));
  }

  @override
  Future<Map<String, dynamic>> createTransaction(Map<String, dynamic> body) async {
    return asJsonMap(await _api.createTransaction(body));
  }

  @override
  Future<Map<String, dynamic>> updateTransaction(
    String remoteId,
    Map<String, dynamic> body,
  ) async {
    return asJsonMap(await _api.updateTransaction(remoteId, body));
  }

  @override
  Future<void> deleteTransaction(String remoteId) {
    return _api.deleteTransaction(remoteId);
  }

  @override
  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> body) async {
    return asJsonMap(await _api.createCategory(body));
  }

  @override
  Future<Map<String, dynamic>> updateCategory(
    String id,
    Map<String, dynamic> body,
  ) async {
    return asJsonMap(await _api.updateCategory(id, body));
  }

  @override
  Future<Map<String, dynamic>> getCurrencies({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getCurrencies(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getAccounts({
    String type = 'all',
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getAccounts(type: type, page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getCategories({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getCategories(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getBudgets({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
    String? start,
    String? end,
  }) async {
    return asJsonMap(
      await _api.getBudgets(
        page: page,
        limit: limit,
        start: start,
        end: end,
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> getBudgetLimits({
    required String start,
    required String end,
    int? page,
    int? limit,
  }) async {
    return asJsonMap(
      await _api.getBudgetLimits(
        start: start,
        end: end,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> getBills({
    String? start,
    String? end,
    int? page,
    int? limit,
  }) async {
    return asJsonMap(
      await _api.getBills(
        start: start,
        end: end,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> getPiggyBanks({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getPiggyBanks(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getTags({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getTags(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getLinkTypes({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getLinkTypes(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getTransactionLinks({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getTransactionLinks(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> getAttachments({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
  }) async {
    return asJsonMap(await _api.getAttachments(page: page, limit: limit));
  }

  @override
  Future<Map<String, dynamic>> createAttachment(Map<String, dynamic> body) async {
    return asJsonMap(await _api.createAttachment(body));
  }

  @override
  Future<void> uploadAttachment(String remoteId, Uint8List bytes) async {
    final dio = _dio;
    if (dio == null) {
      throw StateError('Dio instance required for binary attachment upload.');
    }
    final path = ApiEndpoints.attachmentUpload.replaceFirst('{id}', remoteId);
    await dio.post<void>(
      path,
      data: Stream.fromIterable(<List<int>>[bytes]),
      options: Options(
        contentType: 'application/octet-stream',
        headers: <String, dynamic>{'Content-Length': bytes.length},
      ),
    );
  }

  @override
  Future<void> deleteAttachment(String remoteId) {
    return _api.deleteAttachment(remoteId);
  }

  @override
  Future<Map<String, dynamic>> getTransactions({
    int page = 1,
    int limit = AppConstants.defaultPageLimit,
    String? start,
    String? end,
    String? type,
  }) async {
    return asJsonMap(
      await _api.getTransactions(
        page: page,
        limit: limit,
        start: start,
        end: end,
        type: type,
      ),
    );
  }
}
