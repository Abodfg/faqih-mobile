import '../database.dart';

class YemenmobileTable extends SupabaseTable<YemenmobileRow> {
  @override
  String get tableName => 'yemenmobile';

  @override
  YemenmobileRow createRow(Map<String, dynamic> data) => YemenmobileRow(data);
}

class YemenmobileRow extends SupabaseDataRow {
  YemenmobileRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => YemenmobileTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  String? get networktype => getField<String>('networktype');
  set networktype(String? value) => setField<String>('networktype', value);

  String? get mainname => getField<String>('mainname');
  set mainname(String? value) => setField<String>('mainname', value);

  double? get cost => getField<double>('cost');
  set cost(double? value) => setField<double>('cost', value);

  String? get oferId => getField<String>('ofer_id');
  set oferId(String? value) => setField<String>('ofer_id', value);

  String? get info => getField<String>('info');
  set info(String? value) => setField<String>('info', value);
}
