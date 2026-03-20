// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SearchStruct extends BaseStruct {
  SearchStruct({
    String? name,
    String? mobile,
  })  : _name = name,
        _mobile = mobile;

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

  static SearchStruct fromMap(Map<String, dynamic> data) => SearchStruct(
        name: data['name'] as String?,
        mobile: data['mobile'] as String?,
      );

  static SearchStruct? maybeFromMap(dynamic data) =>
      data is Map ? SearchStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'mobile': _mobile,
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
      }.withoutNulls;

  static SearchStruct fromSerializableMap(Map<String, dynamic> data) =>
      SearchStruct(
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
      );

  @override
  String toString() => 'SearchStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SearchStruct &&
        name == other.name &&
        mobile == other.mobile;
  }

  @override
  int get hashCode => const ListEquality().hash([name, mobile]);
}

SearchStruct createSearchStruct({
  String? name,
  String? mobile,
}) =>
    SearchStruct(
      name: name,
      mobile: mobile,
    );
