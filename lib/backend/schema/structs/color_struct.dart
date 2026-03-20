// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ColorStruct extends BaseStruct {
  ColorStruct({
    Color? waite,
    Color? red,
  })  : _waite = waite,
        _red = red;

  // "waite" field.
  Color? _waite;
  Color get waite => _waite ?? const Color(0xFF2EBB19);
  set waite(Color? val) => _waite = val;

  bool hasWaite() => _waite != null;

  // "red" field.
  Color? _red;
  Color get red => _red ?? const Color(0xFFD00315);
  set red(Color? val) => _red = val;

  bool hasRed() => _red != null;

  static ColorStruct fromMap(Map<String, dynamic> data) => ColorStruct(
        waite: getSchemaColor(data['waite']),
        red: getSchemaColor(data['red']),
      );

  static ColorStruct? maybeFromMap(dynamic data) =>
      data is Map ? ColorStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'waite': _waite,
        'red': _red,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'waite': serializeParam(
          _waite,
          ParamType.Color,
        ),
        'red': serializeParam(
          _red,
          ParamType.Color,
        ),
      }.withoutNulls;

  static ColorStruct fromSerializableMap(Map<String, dynamic> data) =>
      ColorStruct(
        waite: deserializeParam(
          data['waite'],
          ParamType.Color,
          false,
        ),
        red: deserializeParam(
          data['red'],
          ParamType.Color,
          false,
        ),
      );

  @override
  String toString() => 'ColorStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ColorStruct && waite == other.waite && red == other.red;
  }

  @override
  int get hashCode => const ListEquality().hash([waite, red]);
}

ColorStruct createColorStruct({
  Color? waite,
  Color? red,
}) =>
    ColorStruct(
      waite: waite,
      red: red,
    );
