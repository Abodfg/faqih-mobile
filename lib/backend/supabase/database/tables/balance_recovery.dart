import '../database.dart';

class BalanceRecoveryTable extends SupabaseTable<BalanceRecoveryRow> {
  @override
  String get tableName => 'balance recovery';

  @override
  BalanceRecoveryRow createRow(Map<String, dynamic> data) =>
      BalanceRecoveryRow(data);
}

class BalanceRecoveryRow extends SupabaseDataRow {
  BalanceRecoveryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BalanceRecoveryTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get number => getField<String>('number');
  set number(String? value) => setField<String>('number', value);

  String? get errror => getField<String>('errror');
  set errror(String? value) => setField<String>('errror', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get numReffrence => getField<String>('num-reffrence');
  set numReffrence(String? value) => setField<String>('num-reffrence', value);
}
