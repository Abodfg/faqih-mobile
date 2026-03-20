import '../database.dart';

class YearlyReportsTable extends SupabaseTable<YearlyReportsRow> {
  @override
  String get tableName => 'yearly_reports';

  @override
  YearlyReportsRow createRow(Map<String, dynamic> data) =>
      YearlyReportsRow(data);
}

class YearlyReportsRow extends SupabaseDataRow {
  YearlyReportsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => YearlyReportsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  double? get totalAmount => getField<double>('total_amount');
  set totalAmount(double? value) => setField<double>('total_amount', value);

  String? get year => getField<String>('year');
  set year(String? value) => setField<String>('year', value);
}
