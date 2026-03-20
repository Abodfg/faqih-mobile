import '../database.dart';

class ProcessTable extends SupabaseTable<ProcessRow> {
  @override
  String get tableName => 'process';

  @override
  ProcessRow createRow(Map<String, dynamic> data) => ProcessRow(data);
}

class ProcessRow extends SupabaseDataRow {
  ProcessRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProcessTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get yemenMobile => getField<double>('yemen_mobile');
  set yemenMobile(double? value) => setField<double>('yemen_mobile', value);

  double? get you => getField<double>('you');
  set you(double? value) => setField<double>('you', value);

  double? get sabafone => getField<double>('sabafone');
  set sabafone(double? value) => setField<double>('sabafone', value);

  double? get yai => getField<double>('yai');
  set yai(double? value) => setField<double>('yai', value);

  double? get yemen4g => getField<double>('yemen4g');
  set yemen4g(double? value) => setField<double>('yemen4g', value);

  double? get adsl => getField<double>('adsl');
  set adsl(double? value) => setField<double>('adsl', value);

  double? get games => getField<double>('games');
  set games(double? value) => setField<double>('games', value);

  double? get apps => getField<double>('apps');
  set apps(double? value) => setField<double>('apps', value);

  double? get cards => getField<double>('cards');
  set cards(double? value) => setField<double>('cards', value);

  double? get totail => getField<double>('totail');
  set totail(double? value) => setField<double>('totail', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);
}
