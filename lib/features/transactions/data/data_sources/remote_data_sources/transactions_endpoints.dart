abstract final class TransactionsEndpoints {
  const TransactionsEndpoints._();

  static const String root = '/v1/transactions';
  static String byId(String id) => '/v1/transactions/$id';
}
