import '../database.dart';

class TransactionsTable extends SupabaseTable<TransactionsRow> {
  @override
  String get tableName => 'transactions';

  @override
  TransactionsRow createRow(Map<String, dynamic> data) => TransactionsRow(data);
}

class TransactionsRow extends SupabaseDataRow {
  TransactionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TransactionsTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  String? get phoneNumber => getField<String>('phone_number');
  set phoneNumber(String? value) => setField<String>('phone_number', value);

  String? get actionType => getField<String>('action_type');
  set actionType(String? value) => setField<String>('action_type', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get customReference => getField<String>('custom_reference');
  set customReference(String? value) =>
      setField<String>('custom_reference', value);

  String? get providerReference => getField<String>('provider_reference');
  set providerReference(String? value) =>
      setField<String>('provider_reference', value);

  String? get errorCode => getField<String>('error_code');
  set errorCode(String? value) => setField<String>('error_code', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  dynamic? get requestData => getField<dynamic>('request_data');
  set requestData(dynamic? value) => setField<dynamic>('request_data', value);

  dynamic? get responseData => getField<dynamic>('response_data');
  set responseData(dynamic? value) => setField<dynamic>('response_data', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get payMethod => getField<String>('pay-method');
  set payMethod(String? value) => setField<String>('pay-method', value);

  double? get priceDollar => getField<double>('price_dollar');
  set priceDollar(double? value) => setField<double>('price_dollar', value);

  bool? get shopComplet => getField<bool>('shop complet');
  set shopComplet(bool? value) => setField<bool>('shop complet', value);

  String? get resultOrder => getField<String>('result_order');
  set resultOrder(String? value) => setField<String>('result_order', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get phone => getField<int>('phone');
  set phone(int? value) => setField<int>('phone', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  bool? get api => getField<bool>('api');
  set api(bool? value) => setField<bool>('api', value);
}
