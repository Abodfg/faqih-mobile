import '../database.dart';

class WalletTable extends SupabaseTable<WalletRow> {
  @override
  String get tableName => 'wallet';

  @override
  WalletRow createRow(Map<String, dynamic> data) => WalletRow(data);
}

class WalletRow extends SupabaseDataRow {
  WalletRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WalletTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get walletYe => getField<double>('wallet_ye');
  set walletYe(double? value) => setField<double>('wallet_ye', value);

  double? get walletDollar => getField<double>('wallet_dollar');
  set walletDollar(double? value) => setField<double>('wallet_dollar', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String get phoneNumber => getField<String>('phone_number')!;
  set phoneNumber(String value) => setField<String>('phone_number', value);
}
