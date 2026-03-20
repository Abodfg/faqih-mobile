import '../database.dart';

class TopUpTable extends SupabaseTable<TopUpRow> {
  @override
  String get tableName => 'top_up';

  @override
  TopUpRow createRow(Map<String, dynamic> data) => TopUpRow(data);
}

class TopUpRow extends SupabaseDataRow {
  TopUpRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TopUpTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  double? get priceDollar => getField<double>('price_dollar');
  set priceDollar(double? value) => setField<double>('price_dollar', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get nameSender => getField<String>('name_sender');
  set nameSender(String? value) => setField<String>('name_sender', value);

  String? get mobileSender => getField<String>('mobile_sender');
  set mobileSender(String? value) => setField<String>('mobile_sender', value);

  String? get actionType => getField<String>('action_type');
  set actionType(String? value) => setField<String>('action_type', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get currency => getField<String>('currency');
  set currency(String? value) => setField<String>('currency', value);

  int? get refrence => getField<int>('refrence');
  set refrence(int? value) => setField<int>('refrence', value);
}
