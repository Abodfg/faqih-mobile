// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypenetworkStruct extends BaseStruct {
  TypenetworkStruct({
    int? yemenmobile,
  }) : _yemenmobile = yemenmobile;

  // "yemenmobile" field.
  int? _yemenmobile;
  int get yemenmobile => _yemenmobile ?? 78;
  set yemenmobile(int? val) => _yemenmobile = val;

  void incrementYemenmobile(int amount) => yemenmobile = yemenmobile + amount;

  bool hasYemenmobile() => _yemenmobile != null;

  static TypenetworkStruct fromMap(Map<String, dynamic> data) =>
      TypenetworkStruct(
        yemenmobile: castToType<int>(data['yemenmobile']),
      );

  static TypenetworkStruct? maybeFromMap(dynamic data) => data is Map
      ? TypenetworkStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'yemenmobile': _yemenmobile,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'yemenmobile': serializeParam(
          _yemenmobile,
          ParamType.int,
        ),
      }.withoutNulls;

  static TypenetworkStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypenetworkStruct(
        yemenmobile: deserializeParam(
          data['yemenmobile'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'TypenetworkStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TypenetworkStruct && yemenmobile == other.yemenmobile;
  }

  @override
  int get hashCode => const ListEquality().hash([yemenmobile]);
}

TypenetworkStruct createTypenetworkStruct({
  int? yemenmobile,
}) =>
    TypenetworkStruct(
      yemenmobile: yemenmobile,
    );
