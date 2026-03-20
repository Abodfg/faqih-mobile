import '../database.dart';

class FaqihMobileTable extends SupabaseTable<FaqihMobileRow> {
  @override
  String get tableName => 'faqih mobile';

  @override
  FaqihMobileRow createRow(Map<String, dynamic> data) => FaqihMobileRow(data);
}

class FaqihMobileRow extends SupabaseDataRow {
  FaqihMobileRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FaqihMobileTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  bool? get active => getField<bool>('active');
  set active(bool? value) => setField<bool>('active', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);
}
