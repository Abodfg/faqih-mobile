import '../database.dart';

class AdsTable extends SupabaseTable<AdsRow> {
  @override
  String get tableName => 'ADS';

  @override
  AdsRow createRow(Map<String, dynamic> data) => AdsRow(data);
}

class AdsRow extends SupabaseDataRow {
  AdsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('IMAGE');
  set image(String? value) => setField<String>('IMAGE', value);
}
