import '../database.dart';

class Yemen4gTable extends SupabaseTable<Yemen4gRow> {
  @override
  String get tableName => 'YEMEN4G';

  @override
  Yemen4gRow createRow(Map<String, dynamic> data) => Yemen4gRow(data);
}

class Yemen4gRow extends SupabaseDataRow {
  Yemen4gRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => Yemen4gTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('NAME');
  set name(String? value) => setField<String>('NAME', value);

  double? get amount => getField<double>('AMOUNT');
  set amount(double? value) => setField<double>('AMOUNT', value);

  double? get cost => getField<double>('COST');
  set cost(double? value) => setField<double>('COST', value);

  String? get offerId => getField<String>('OFFER-ID');
  set offerId(String? value) => setField<String>('OFFER-ID', value);

  String? get info => getField<String>('info');
  set info(String? value) => setField<String>('info', value);
}
