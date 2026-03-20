// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewStruct extends BaseStruct {
  ReviewStruct({
    double? number,
    String? feedback,
    UserStruct? user,
    DateTime? date,
  })  : _number = number,
        _feedback = feedback,
        _user = user,
        _date = date;

  // "number" field.
  double? _number;
  double get number => _number ?? 0.0;
  set number(double? val) => _number = val;

  void incrementNumber(double amount) => number = number + amount;

  bool hasNumber() => _number != null;

  // "feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  set feedback(String? val) => _feedback = val;

  bool hasFeedback() => _feedback != null;

  // "user" field.
  UserStruct? _user;
  UserStruct get user => _user ?? UserStruct();
  set user(UserStruct? val) => _user = val;

  void updateUser(Function(UserStruct) updateFn) {
    updateFn(_user ??= UserStruct());
  }

  bool hasUser() => _user != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  static ReviewStruct fromMap(Map<String, dynamic> data) => ReviewStruct(
        number: castToType<double>(data['number']),
        feedback: data['feedback'] as String?,
        user: data['user'] is UserStruct
            ? data['user']
            : UserStruct.maybeFromMap(data['user']),
        date: data['date'] as DateTime?,
      );

  static ReviewStruct? maybeFromMap(dynamic data) =>
      data is Map ? ReviewStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'number': _number,
        'feedback': _feedback,
        'user': _user?.toMap(),
        'date': _date,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'number': serializeParam(
          _number,
          ParamType.double,
        ),
        'feedback': serializeParam(
          _feedback,
          ParamType.String,
        ),
        'user': serializeParam(
          _user,
          ParamType.DataStruct,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ReviewStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReviewStruct(
        number: deserializeParam(
          data['number'],
          ParamType.double,
          false,
        ),
        feedback: deserializeParam(
          data['feedback'],
          ParamType.String,
          false,
        ),
        user: deserializeStructParam(
          data['user'],
          ParamType.DataStruct,
          false,
          structBuilder: UserStruct.fromSerializableMap,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ReviewStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReviewStruct &&
        number == other.number &&
        feedback == other.feedback &&
        user == other.user &&
        date == other.date;
  }

  @override
  int get hashCode => const ListEquality().hash([number, feedback, user, date]);
}

ReviewStruct createReviewStruct({
  double? number,
  String? feedback,
  UserStruct? user,
  DateTime? date,
}) =>
    ReviewStruct(
      number: number,
      feedback: feedback,
      user: user ?? UserStruct(),
      date: date,
    );
