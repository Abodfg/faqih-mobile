import '../database.dart';

class MonthlyReportsTable extends SupabaseTable<MonthlyReportsRow> {
  @override
  String get tableName => 'monthly_reports';

  @override
  MonthlyReportsRow createRow(Map<String, dynamic> data) =>
      MonthlyReportsRow(data);
}

class MonthlyReportsRow extends SupabaseDataRow {
  MonthlyReportsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MonthlyReportsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  double? get totalAmount => getField<double>('total_amount');
  set totalAmount(double? value) => setField<double>('total_amount', value);

  String? get monthYear => getField<String>('month_year');
  set monthYear(String? value) => setField<String>('month_year', value);
}
