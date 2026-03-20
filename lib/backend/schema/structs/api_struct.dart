// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ApiStruct extends BaseStruct {
  ApiStruct({
    String? sd,
    String? trx,
    String? msg,
  })  : _sd = sd,
        _trx = trx,
        _msg = msg;

  // "SD" field.
  String? _sd;
  String get sd => _sd ?? '';
  set sd(String? val) => _sd = val;

  bool hasSd() => _sd != null;

  // "TRX" field.
  String? _trx;
  String get trx => _trx ?? '';
  set trx(String? val) => _trx = val;

  bool hasTrx() => _trx != null;

  // "MSG" field.
  String? _msg;
  String get msg => _msg ?? '';
  set msg(String? val) => _msg = val;

  bool hasMsg() => _msg != null;

  static ApiStruct fromMap(Map<String, dynamic> data) => ApiStruct(
        sd: data['SD'] as String?,
        trx: data['TRX'] as String?,
        msg: data['MSG'] as String?,
      );

  static ApiStruct? maybeFromMap(dynamic data) =>
      data is Map ? ApiStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'SD': _sd,
        'TRX': _trx,
        'MSG': _msg,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'SD': serializeParam(
          _sd,
          ParamType.String,
        ),
        'TRX': serializeParam(
          _trx,
          ParamType.String,
        ),
        'MSG': serializeParam(
          _msg,
          ParamType.String,
        ),
      }.withoutNulls;

  static ApiStruct fromSerializableMap(Map<String, dynamic> data) => ApiStruct(
        sd: deserializeParam(
          data['SD'],
          ParamType.String,
          false,
        ),
        trx: deserializeParam(
          data['TRX'],
          ParamType.String,
          false,
        ),
        msg: deserializeParam(
          data['MSG'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ApiStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ApiStruct &&
        sd == other.sd &&
        trx == other.trx &&
        msg == other.msg;
  }

  @override
  int get hashCode => const ListEquality().hash([sd, trx, msg]);
}

ApiStruct createApiStruct({
  String? sd,
  String? trx,
  String? msg,
}) =>
    ApiStruct(
      sd: sd,
      trx: trx,
      msg: msg,
    );
