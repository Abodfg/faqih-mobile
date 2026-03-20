import '../database.dart';

class SabafonTable extends SupabaseTable<SabafonRow> {
  @override
  String get tableName => 'sabafon';

  @override
  SabafonRow createRow(Map<String, dynamic> data) => SabafonRow(data);
}

class SabafonRow extends SupabaseDataRow {
  SabafonRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SabafonTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  String? get mainname => getField<String>('mainname');
  set mainname(String? value) => setField<String>('mainname', value);

  String? get networktype => getField<String>('networktype');
  set networktype(String? value) => setField<String>('networktype', value);

  double? get cost => getField<double>('cost');
  set cost(double? value) => setField<double>('cost', value);

  String? get idOffer => getField<String>('id-offer');
  set idOffer(String? value) => setField<String>('id-offer', value);

  String? get info => getField<String>('info');
  set info(String? value) => setField<String>('info', value);
}
