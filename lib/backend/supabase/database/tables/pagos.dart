import '../database.dart';

class PagosTable extends SupabaseTable<PagosRow> {
  @override
  String get tableName => 'Pagos';

  @override
  PagosRow createRow(Map<String, dynamic> data) => PagosRow(data);
}

class PagosRow extends SupabaseDataRow {
  PagosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PagosTable();

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  double? get cantidad => getField<double>('cantidad');
  set cantidad(double? value) => setField<double>('cantidad', value);

  String? get nota => getField<String>('Nota');
  set nota(String? value) => setField<String>('Nota', value);

  String? get corrence => getField<String>('corrence');
  set corrence(String? value) => setField<String>('corrence', value);

  int? get numberref => getField<int>('numberref');
  set numberref(int? value) => setField<int>('numberref', value);

  String? get usuario => getField<String>('usuario');
  set usuario(String? value) => setField<String>('usuario', value);

  String? get receptor => getField<String>('Receptor');
  set receptor(String? value) => setField<String>('Receptor', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);
}
