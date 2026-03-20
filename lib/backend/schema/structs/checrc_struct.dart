// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChecrcStruct extends BaseStruct {
  ChecrcStruct({
    int? rc,
  }) : _rc = rc;

  // "RC" field.
  int? _rc;
  int get rc => _rc ?? 0;
  set rc(int? val) => _rc = val;

  void incrementRc(int amount) => rc = rc + amount;

  bool hasRc() => _rc != null;

  static ChecrcStruct fromMap(Map<String, dynamic> data) => ChecrcStruct(
        rc: castToType<int>(data['RC']),
      );

  static ChecrcStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChecrcStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'RC': _rc,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'RC': serializeParam(
          _rc,
          ParamType.int,
        ),
      }.withoutNulls;

  static ChecrcStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChecrcStruct(
        rc: deserializeParam(
          data['RC'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ChecrcStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChecrcStruct && rc == other.rc;
  }

  @override
  int get hashCode => const ListEquality().hash([rc]);
}

ChecrcStruct createChecrcStruct({
  int? rc,
}) =>
    ChecrcStruct(
      rc: rc,
    );
