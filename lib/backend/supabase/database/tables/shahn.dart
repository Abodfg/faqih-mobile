import '../database.dart';

class ShahnTable extends SupabaseTable<ShahnRow> {
  @override
  String get tableName => 'shahn';

  @override
  ShahnRow createRow(Map<String, dynamic> data) => ShahnRow(data);
}

class ShahnRow extends SupabaseDataRow {
  ShahnRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ShahnTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  int? get numberReff => getField<int>('number_reff');
  set numberReff(int? value) => setField<int>('number_reff', value);

  String? get number => getField<String>('number');
  set number(String? value) => setField<String>('number', value);

  String? get networkName => getField<String>('network-name');
  set networkName(String? value) => setField<String>('network-name', value);

  String? get nameShahn => getField<String>('name-shahn');
  set nameShahn(String? value) => setField<String>('name-shahn', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  bool? get state => getField<bool>('state');
  set state(bool? value) => setField<bool>('state', value);
}
