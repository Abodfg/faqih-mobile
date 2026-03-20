import '../database.dart';

class RewordTable extends SupabaseTable<RewordRow> {
  @override
  String get tableName => 'reword';

  @override
  RewordRow createRow(Map<String, dynamic> data) => RewordRow(data);
}

class RewordRow extends SupabaseDataRow {
  RewordRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RewordTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);
}
