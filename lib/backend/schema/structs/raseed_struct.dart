// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RaseedStruct extends BaseStruct {
  RaseedStruct({
    String? name,
    int? number,
    String? image,
  })  : _name = name,
        _number = number,
        _image = image;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "number" field.
  int? _number;
  int get number => _number ?? 0;
  set number(int? val) => _number = val;

  void incrementNumber(int amount) => number = number + amount;

  bool hasNumber() => _number != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  static RaseedStruct fromMap(Map<String, dynamic> data) => RaseedStruct(
        name: data['name'] as String?,
        number: castToType<int>(data['number']),
        image: data['image'] as String?,
      );

  static RaseedStruct? maybeFromMap(dynamic data) =>
      data is Map ? RaseedStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'number': _number,
        'image': _image,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'number': serializeParam(
          _number,
          ParamType.int,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
      }.withoutNulls;

  static RaseedStruct fromSerializableMap(Map<String, dynamic> data) =>
      RaseedStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        number: deserializeParam(
          data['number'],
          ParamType.int,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RaseedStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RaseedStruct &&
        name == other.name &&
        number == other.number &&
        image == other.image;
  }

  @override
  int get hashCode => const ListEquality().hash([name, number, image]);
}

RaseedStruct createRaseedStruct({
  String? name,
  int? number,
  String? image,
}) =>
    RaseedStruct(
      name: name,
      number: number,
      image: image,
    );
