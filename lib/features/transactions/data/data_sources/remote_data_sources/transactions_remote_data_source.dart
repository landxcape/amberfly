import 'dart:typed_data';

import 'package:amberfly/core/network/api_endpoints.dart';
import 'package:amberfly/core/network/firefly_api_service.dart';
import 'package:dio/dio.dart';

abstract class TransactionsRemoteDataSource {
  Future<Map<String, dynamic>> fetchTransactionById(String remoteId);
  Future<Uint8List> downloadAttachment(String remoteId);
}

class TransactionsRemoteDataSourceImpl implements TransactionsRemoteDataSource {
  const TransactionsRemoteDataSourceImpl(this._apiService, [this._dio]);

  final FireflyApiService _apiService;
  final Dio? _dio;

  @override
  Future<Map<String, dynamic>> fetchTransactionById(String remoteId) async {
    return asJsonMap(await _apiService.getTransactionById(remoteId));
  }

  @override
  Future<Uint8List> downloadAttachment(String remoteId) async {
    final dio = _dio;
    if (dio == null) {
      throw StateError('Dio instance required for binary attachment download.');
    }
    final path = ApiEndpoints.attachmentDownload.replaceFirst('{id}', remoteId);
    final response = await dio.get<List<int>>(
      path,
      options: Options(responseType: ResponseType.bytes),
    );
    final data = response.data;
    if (data == null || data.isEmpty) {
      return Uint8List(0);
    }
    return Uint8List.fromList(data);
  }
}
