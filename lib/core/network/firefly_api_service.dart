import 'package:amberfly/core/network/api_endpoints.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'firefly_api_service.g.dart';

/// Extracts a JSON object map from a Retrofit [HttpResponse].
Map<String, dynamic> asJsonMap(HttpResponse<dynamic> response) {
  final data = response.data;
  if (data is Map<String, dynamic>) return data;
  if (data is Map) return Map<String, dynamic>.from(data);
  return <String, dynamic>{};
}

/// Shared Retrofit service matching Firefly III OpenAPI v6.7.8 (`/api/v1`).
/// Uses [HttpResponse<dynamic>] because `retrofit_generator` 10.3.x emits invalid
/// `dynamic.fromJson(...)` for raw `Future<Map<String, dynamic>>` return types.
@RestApi()
abstract class FireflyApiService {
  factory FireflyApiService(Dio dio, {String baseUrl}) = _FireflyApiService;

  @GET(ApiEndpoints.about)
  Future<HttpResponse<dynamic>> getAbout({
    @DioOptions() Options? options,
  });

  @GET(ApiEndpoints.configuration)
  Future<HttpResponse<dynamic>> getConfiguration({
    @DioOptions() Options? options,
  });

  @GET(ApiEndpoints.currencies)
  Future<HttpResponse<dynamic>> getCurrencies({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.accounts)
  Future<HttpResponse<dynamic>> getAccounts({
    @Query('type') String? type,
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.accountById)
  Future<HttpResponse<dynamic>> getAccountById(@Path('id') String id);

  @POST(ApiEndpoints.accounts)
  Future<HttpResponse<dynamic>> createAccount(@Body() Map<String, dynamic> body);

  @PUT(ApiEndpoints.accountById)
  Future<HttpResponse<dynamic>> updateAccount(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiEndpoints.categories)
  Future<HttpResponse<dynamic>> getCategories({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @POST(ApiEndpoints.categories)
  Future<HttpResponse<dynamic>> createCategory(@Body() Map<String, dynamic> body);

  @PUT(ApiEndpoints.categoryById)
  Future<HttpResponse<dynamic>> updateCategory(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiEndpoints.budgets)
  Future<HttpResponse<dynamic>> getBudgets({
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('start') String? start,
    @Query('end') String? end,
  });

  @GET(ApiEndpoints.budgetLimits)
  Future<HttpResponse<dynamic>> getBudgetLimits({
    @Query('start') required String start,
    @Query('end') required String end,
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.bills)
  Future<HttpResponse<dynamic>> getBills({
    @Query('start') String? start,
    @Query('end') String? end,
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.piggyBanks)
  Future<HttpResponse<dynamic>> getPiggyBanks({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.tags)
  Future<HttpResponse<dynamic>> getTags({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.transactions)
  Future<HttpResponse<dynamic>> getTransactions({
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('start') String? start,
    @Query('end') String? end,
    @Query('type') String? type,
  });

  @GET(ApiEndpoints.transactionById)
  Future<HttpResponse<dynamic>> getTransactionById(@Path('id') String id);

  @POST(ApiEndpoints.transactions)
  Future<HttpResponse<dynamic>> createTransaction(@Body() Map<String, dynamic> body);

  @PUT(ApiEndpoints.transactionById)
  Future<HttpResponse<dynamic>> updateTransaction(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiEndpoints.transactionById)
  Future<void> deleteTransaction(@Path('id') String id);

  @GET(ApiEndpoints.linkTypes)
  Future<HttpResponse<dynamic>> getLinkTypes({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.transactionLinks)
  Future<HttpResponse<dynamic>> getTransactionLinks({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.transactionJournalLinks)
  Future<HttpResponse<dynamic>> getTransactionJournalLinks(
    @Path('id') String id, {
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.attachments)
  Future<HttpResponse<dynamic>> getAttachments({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET(ApiEndpoints.transactionAttachments)
  Future<HttpResponse<dynamic>> getTransactionAttachments(
    @Path('id') String id, {
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @POST(ApiEndpoints.attachments)
  Future<HttpResponse<dynamic>> createAttachment(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiEndpoints.attachmentById)
  Future<void> deleteAttachment(@Path('id') String id);

  @GET(ApiEndpoints.searchTransactions)
  Future<HttpResponse<dynamic>> searchTransactions({
    @Query('query') required String query,
    @Query('page') int? page,
    @Query('limit') int? limit,
  });
}
