import '../database.dart';

class ProceceTable extends SupabaseTable<ProceceRow> {
  @override
  String get tableName => 'PROCECE';

  @override
  ProceceRow createRow(Map<String, dynamic> data) => ProceceRow(data);
}

class ProceceRow extends SupabaseDataRow {
  ProceceRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProceceTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  double? get yemenMobile => getField<double>('yemen-mobile');
  set yemenMobile(double? value) => setField<double>('yemen-mobile', value);

  double? get you => getField<double>('you');
  set you(double? value) => setField<double>('you', value);

  double? get yField => getField<double>('Y');
  set yField(double? value) => setField<double>('Y', value);

  double? get sabafon => getField<double>('sabafon');
  set sabafon(double? value) => setField<double>('sabafon', value);

  double? get totale => getField<double>('totale');
  set totale(double? value) => setField<double>('totale', value);

  DateTime? get from => getField<DateTime>('from');
  set from(DateTime? value) => setField<DateTime>('from', value);

  DateTime? get to => getField<DateTime>('to');
  set to(DateTime? value) => setField<DateTime>('to', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  double? get yemen4g => getField<double>('yemen4g');
  set yemen4g(double? value) => setField<double>('yemen4g', value);

  double? get adsl => getField<double>('adsl');
  set adsl(double? value) => setField<double>('adsl', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);
}
