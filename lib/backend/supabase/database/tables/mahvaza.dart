import '../database.dart';

class MahvazaTable extends SupabaseTable<MahvazaRow> {
  @override
  String get tableName => 'mahvaza';

  @override
  MahvazaRow createRow(Map<String, dynamic> data) => MahvazaRow(data);
}

class MahvazaRow extends SupabaseDataRow {
  MahvazaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MahvazaTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get number => getField<int>('number');
  set number(int? value) => setField<int>('number', value);
}
