import '../database.dart';

class NotiffcationTable extends SupabaseTable<NotiffcationRow> {
  @override
  String get tableName => 'notiffcation';

  @override
  NotiffcationRow createRow(Map<String, dynamic> data) => NotiffcationRow(data);
}

class NotiffcationRow extends SupabaseDataRow {
  NotiffcationRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => NotiffcationTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get email => getField<String>('EMAIL');
  set email(String? value) => setField<String>('EMAIL', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);
}
