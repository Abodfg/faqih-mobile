import '../database.dart';

class AllRaseedTable extends SupabaseTable<AllRaseedRow> {
  @override
  String get tableName => 'all-raseed';

  @override
  AllRaseedRow createRow(Map<String, dynamic> data) => AllRaseedRow(data);
}

class AllRaseedRow extends SupabaseDataRow {
  AllRaseedRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AllRaseedTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get number => getField<String>('number');
  set number(String? value) => setField<String>('number', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get refrence => getField<String>('refrence');
  set refrence(String? value) => setField<String>('refrence', value);

  String? get network => getField<String>('network');
  set network(String? value) => setField<String>('network', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);
}
