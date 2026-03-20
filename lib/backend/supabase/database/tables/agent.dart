import '../database.dart';

class AgentTable extends SupabaseTable<AgentRow> {
  @override
  String get tableName => 'agent';

  @override
  AgentRow createRow(Map<String, dynamic> data) => AgentRow(data);
}

class AgentRow extends SupabaseDataRow {
  AgentRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AgentTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get number => getField<int>('number');
  set number(int? value) => setField<int>('number', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);

  String? get agentId => getField<String>('agent-id');
  set agentId(String? value) => setField<String>('agent-id', value);

  int? get numberuid => getField<int>('numberuid');
  set numberuid(int? value) => setField<int>('numberuid', value);

  String? get frontUid => getField<String>('front-uid');
  set frontUid(String? value) => setField<String>('front-uid', value);

  String? get backUid => getField<String>('back-uid');
  set backUid(String? value) => setField<String>('back-uid', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  String? get typofactivity => getField<String>('typofactivity');
  set typofactivity(String? value) => setField<String>('typofactivity', value);

  int? get order => getField<int>('ORDER');
  set order(int? value) => setField<int>('ORDER', value);

  int? get level => getField<int>('LEVEL');
  set level(int? value) => setField<int>('LEVEL', value);

  String? get active => getField<String>('ACTIVE');
  set active(String? value) => setField<String>('ACTIVE', value);

  double? get yemenmobileA => getField<double>('yemenmobile-A');
  set yemenmobileA(double? value) => setField<double>('yemenmobile-A', value);

  double? get youA => getField<double>('you-A');
  set youA(double? value) => setField<double>('you-A', value);

  double? get yA => getField<double>('y-A');
  set yA(double? value) => setField<double>('y-A', value);

  double? get sabafoneA => getField<double>('sabafone-A');
  set sabafoneA(double? value) => setField<double>('sabafone-A', value);

  double? get yemen4gA => getField<double>('yemen4g-A');
  set yemen4gA(double? value) => setField<double>('yemen4g-A', value);

  double? get adslA => getField<double>('adsl-A');
  set adslA(double? value) => setField<double>('adsl-A', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get yemenMobile => getField<String>('yemen-mobile%');
  set yemenMobile(String? value) => setField<String>('yemen-mobile%', value);

  String? get you => getField<String>('you%');
  set you(String? value) => setField<String>('you%', value);

  String? get yField => getField<String>('Y%');
  set yField(String? value) => setField<String>('Y%', value);

  String? get sabafone => getField<String>('SABAFONE%');
  set sabafone(String? value) => setField<String>('SABAFONE%', value);

  String? get yemen4g => getField<String>('YEMEN4G%');
  set yemen4g(String? value) => setField<String>('YEMEN4G%', value);

  String? get adsl => getField<String>('ADSL%');
  set adsl(String? value) => setField<String>('ADSL%', value);

  double? get totailA => getField<double>('TOTAIL-A');
  set totailA(double? value) => setField<double>('TOTAIL-A', value);
}
