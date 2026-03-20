import '../database.dart';

class TopupTable extends SupabaseTable<TopupRow> {
  @override
  String get tableName => 'topup';

  @override
  TopupRow createRow(Map<String, dynamic> data) => TopupRow(data);
}

class TopupRow extends SupabaseDataRow {
  TopupRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TopupTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  String? get mobileUser => getField<String>('mobile-user');
  set mobileUser(String? value) => setField<String>('mobile-user', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  String? get notification => getField<String>('notification');
  set notification(String? value) => setField<String>('notification', value);

  String? get wallet => getField<String>('wallet');
  set wallet(String? value) => setField<String>('wallet', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get currency => getField<String>('currency');
  set currency(String? value) => setField<String>('currency', value);

  bool? get status => getField<bool>('status');
  set status(bool? value) => setField<bool>('status', value);
}
