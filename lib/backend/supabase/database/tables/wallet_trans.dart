import '../database.dart';

class WalletTransTable extends SupabaseTable<WalletTransRow> {
  @override
  String get tableName => 'wallet_trans';

  @override
  WalletTransRow createRow(Map<String, dynamic> data) => WalletTransRow(data);
}

class WalletTransRow extends SupabaseDataRow {
  WalletTransRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WalletTransTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get amountYr => getField<String>('amount_yr');
  set amountYr(String? value) => setField<String>('amount_yr', value);

  String? get amountDollar => getField<String>('amount_dollar');
  set amountDollar(String? value) => setField<String>('amount_dollar', value);

  String? get typeActione => getField<String>('type_actione');
  set typeActione(String? value) => setField<String>('type_actione', value);

  String? get notes => getField<String>('notes');
  set notes(String? value) => setField<String>('notes', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);
}
