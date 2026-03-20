import '../database.dart';

class AdslTable extends SupabaseTable<AdslRow> {
  @override
  String get tableName => 'adsl';

  @override
  AdslRow createRow(Map<String, dynamic> data) => AdslRow(data);
}

class AdslRow extends SupabaseDataRow {
  AdslRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdslTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  double? get coast => getField<double>('coast');
  set coast(double? value) => setField<double>('coast', value);

  String? get offerId => getField<String>('offer-id');
  set offerId(String? value) => setField<String>('offer-id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get info => getField<String>('info');
  set info(String? value) => setField<String>('info', value);
}
