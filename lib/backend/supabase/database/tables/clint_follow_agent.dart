import '../database.dart';

class ClintFollowAgentTable extends SupabaseTable<ClintFollowAgentRow> {
  @override
  String get tableName => 'clint-follow-agent';

  @override
  ClintFollowAgentRow createRow(Map<String, dynamic> data) =>
      ClintFollowAgentRow(data);
}

class ClintFollowAgentRow extends SupabaseDataRow {
  ClintFollowAgentRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ClintFollowAgentTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get number => getField<int>('number');
  set number(int? value) => setField<int>('number', value);

  String? get age => getField<String>('age');
  set age(String? value) => setField<String>('age', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  String? get generd => getField<String>('generd');
  set generd(String? value) => setField<String>('generd', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  bool? get sure => getField<bool>('sure');
  set sure(bool? value) => setField<bool>('sure', value);

  bool? get active => getField<bool>('active');
  set active(bool? value) => setField<bool>('active', value);

  String? get agentId => getField<String>('agent-id');
  set agentId(String? value) => setField<String>('agent-id', value);
}
