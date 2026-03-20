// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LoanStruct extends BaseStruct {
  LoanStruct({
    String? sd,
  }) : _sd = sd;

  // "sd" field.
  String? _sd;
  String get sd => _sd ?? '';
  set sd(String? val) => _sd = val;

  bool hasSd() => _sd != null;

  static LoanStruct fromMap(Map<String, dynamic> data) => LoanStruct(
        sd: data['sd'] as String?,
      );

  static LoanStruct? maybeFromMap(dynamic data) =>
      data is Map ? LoanStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'sd': _sd,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'sd': serializeParam(
          _sd,
          ParamType.String,
        ),
      }.withoutNulls;

  static LoanStruct fromSerializableMap(Map<String, dynamic> data) =>
      LoanStruct(
        sd: deserializeParam(
          data['sd'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'LoanStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LoanStruct && sd == other.sd;
  }

  @override
  int get hashCode => const ListEquality().hash([sd]);
}

LoanStruct createLoanStruct({
  String? sd,
}) =>
    LoanStruct(
      sd: sd,
    );
