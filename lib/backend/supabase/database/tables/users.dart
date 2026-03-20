import '../database.dart';

class UsersTable extends SupabaseTable<UsersRow> {
  @override
  String get tableName => 'users';

  @override
  UsersRow createRow(Map<String, dynamic> data) => UsersRow(data);
}

class UsersRow extends SupabaseDataRow {
  UsersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersTable();

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get desaplyName => getField<String>('desaply_name');
  set desaplyName(String? value) => setField<String>('desaply_name', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get username => getField<String>('username');
  set username(String? value) => setField<String>('username', value);

  String? get corrency => getField<String>('corrency');
  set corrency(String? value) => setField<String>('corrency', value);

  String? get ID => getField<String>('ID');
  set ID(String? value) => setField<String>('ID', value);

  String? get phoneNumber => getField<String>('phone_number');
  set phoneNumber(String? value) => setField<String>('phone_number', value);

  bool? get pincodeenable => getField<bool>('pincodeenable');
  set pincodeenable(bool? value) => setField<bool>('pincodeenable', value);

  bool? get onboardingFinished => getField<bool>('onboardingFinished');
  set onboardingFinished(bool? value) =>
      setField<bool>('onboardingFinished', value);

  String? get pinCode => getField<String>('pin_code');
  set pinCode(String? value) => setField<String>('pin_code', value);

  double? get saldo => getField<double>('SALDO');
  set saldo(double? value) => setField<double>('SALDO', value);

  double? get saldoye => getField<double>('SALDOYE');
  set saldoye(double? value) => setField<double>('SALDOYE', value);

  String? get profilePic => getField<String>('profile-pic');
  set profilePic(String? value) => setField<String>('profile-pic', value);

  String? get fcmToken => getField<String>('fcm_token');
  set fcmToken(String? value) => setField<String>('fcm_token', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get password => getField<String>('password');
  set password(String? value) => setField<String>('password', value);

  bool? get active => getField<bool>('active');
  set active(bool? value) => setField<bool>('active', value);

  bool? get agent => getField<bool>('agent');
  set agent(bool? value) => setField<bool>('agent', value);

  bool? get followAgent => getField<bool>('FOLLOW-AGENT');
  set followAgent(bool? value) => setField<bool>('FOLLOW-AGENT', value);

  String? get agentName => getField<String>('AGENT-NAME');
  set agentName(String? value) => setField<String>('AGENT-NAME', value);

  bool? get dashboard => getField<bool>('DASHBOARD');
  set dashboard(bool? value) => setField<bool>('DASHBOARD', value);

  double? get amount => getField<double>('amount');
  set amount(double? value) => setField<double>('amount', value);

  bool? get reward => getField<bool>('reward');
  set reward(bool? value) => setField<bool>('reward', value);
}
