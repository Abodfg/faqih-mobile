import '../database.dart';

class SendDoneCustomerTable extends SupabaseTable<SendDoneCustomerRow> {
  @override
  String get tableName => 'send-done-customer';

  @override
  SendDoneCustomerRow createRow(Map<String, dynamic> data) =>
      SendDoneCustomerRow(data);
}

class SendDoneCustomerRow extends SupabaseDataRow {
  SendDoneCustomerRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SendDoneCustomerTable();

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

  double? get sabafo => getField<double>('sabafo');
  set sabafo(double? value) => setField<double>('sabafo', value);

  double? get totale => getField<double>('totale');
  set totale(double? value) => setField<double>('totale', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get userMobile => getField<String>('user-mobile');
  set userMobile(String? value) => setField<String>('user-mobile', value);
}
