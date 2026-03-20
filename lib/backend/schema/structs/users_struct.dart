// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersStruct extends BaseStruct {
  UsersStruct({
    String? name,
    String? mobile,
    bool? active,
    bool? agent,
    String? email,
    double? amount,
    String? userId,
    bool? folowAgenr,
    String? agentName,
    bool? reward,
  })  : _name = name,
        _mobile = mobile,
        _active = active,
        _agent = agent,
        _email = email,
        _amount = amount,
        _userId = userId,
        _folowAgenr = folowAgenr,
        _agentName = agentName,
        _reward = reward;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "mobile" field.
  String? _mobile;
  String get mobile => _mobile ?? '';
  set mobile(String? val) => _mobile = val;

  bool hasMobile() => _mobile != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  set active(bool? val) => _active = val;

  bool hasActive() => _active != null;

  // "agent" field.
  bool? _agent;
  bool get agent => _agent ?? false;
  set agent(bool? val) => _agent = val;

  bool hasAgent() => _agent != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "amount" field.
  double? _amount;
  double get amount => _amount ?? 0.0;
  set amount(double? val) => _amount = val;

  void incrementAmount(double amount) => amount = amount + amount;

  bool hasAmount() => _amount != null;

  // "user-id" field.
  String? _userId;
  String get userId => _userId ?? '';
  set userId(String? val) => _userId = val;

  bool hasUserId() => _userId != null;

  // "folow-agenr" field.
  bool? _folowAgenr;
  bool get folowAgenr => _folowAgenr ?? false;
  set folowAgenr(bool? val) => _folowAgenr = val;

  bool hasFolowAgenr() => _folowAgenr != null;

  // "agent-name" field.
  String? _agentName;
  String get agentName => _agentName ?? '';
  set agentName(String? val) => _agentName = val;

  bool hasAgentName() => _agentName != null;

  // "reward" field.
  bool? _reward;
  bool get reward => _reward ?? false;
  set reward(bool? val) => _reward = val;

  bool hasReward() => _reward != null;

  static UsersStruct fromMap(Map<String, dynamic> data) => UsersStruct(
        name: data['name'] as String?,
        mobile: data['mobile'] as String?,
        active: data['active'] as bool?,
        agent: data['agent'] as bool?,
        email: data['email'] as String?,
        amount: castToType<double>(data['amount']),
        userId: data['user-id'] as String?,
        folowAgenr: data['folow-agenr'] as bool?,
        agentName: data['agent-name'] as String?,
        reward: data['reward'] as bool?,
      );

  static UsersStruct? maybeFromMap(dynamic data) =>
      data is Map ? UsersStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'mobile': _mobile,
        'active': _active,
        'agent': _agent,
        'email': _email,
        'amount': _amount,
        'user-id': _userId,
        'folow-agenr': _folowAgenr,
        'agent-name': _agentName,
        'reward': _reward,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'mobile': serializeParam(
          _mobile,
          ParamType.String,
        ),
        'active': serializeParam(
          _active,
          ParamType.bool,
        ),
        'agent': serializeParam(
          _agent,
          ParamType.bool,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'amount': serializeParam(
          _amount,
          ParamType.double,
        ),
        'user-id': serializeParam(
          _userId,
          ParamType.String,
        ),
        'folow-agenr': serializeParam(
          _folowAgenr,
          ParamType.bool,
        ),
        'agent-name': serializeParam(
          _agentName,
          ParamType.String,
        ),
        'reward': serializeParam(
          _reward,
          ParamType.bool,
        ),
      }.withoutNulls;

  static UsersStruct fromSerializableMap(Map<String, dynamic> data) =>
      UsersStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        mobile: deserializeParam(
          data['mobile'],
          ParamType.String,
          false,
        ),
        active: deserializeParam(
          data['active'],
          ParamType.bool,
          false,
        ),
        agent: deserializeParam(
          data['agent'],
          ParamType.bool,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        amount: deserializeParam(
          data['amount'],
          ParamType.double,
          false,
        ),
        userId: deserializeParam(
          data['user-id'],
          ParamType.String,
          false,
        ),
        folowAgenr: deserializeParam(
          data['folow-agenr'],
          ParamType.bool,
          false,
        ),
        agentName: deserializeParam(
          data['agent-name'],
          ParamType.String,
          false,
        ),
        reward: deserializeParam(
          data['reward'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'UsersStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UsersStruct &&
        name == other.name &&
        mobile == other.mobile &&
        active == other.active &&
        agent == other.agent &&
        email == other.email &&
        amount == other.amount &&
        userId == other.userId &&
        folowAgenr == other.folowAgenr &&
        agentName == other.agentName &&
        reward == other.reward;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        mobile,
        active,
        agent,
        email,
        amount,
        userId,
        folowAgenr,
        agentName,
        reward
      ]);
}

UsersStruct createUsersStruct({
  String? name,
  String? mobile,
  bool? active,
  bool? agent,
  String? email,
  double? amount,
  String? userId,
  bool? folowAgenr,
  String? agentName,
  bool? reward,
}) =>
    UsersStruct(
      name: name,
      mobile: mobile,
      active: active,
      agent: agent,
      email: email,
      amount: amount,
      userId: userId,
      folowAgenr: folowAgenr,
      agentName: agentName,
      reward: reward,
    );
