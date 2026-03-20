// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContactStruct extends BaseStruct {
  ContactStruct({
    String? name,
    String? phone,
    String? shortName,
    bool? invited,
  })  : _name = name,
        _phone = phone,
        _shortName = shortName,
        _invited = invited;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  // "shortName" field.
  String? _shortName;
  String get shortName => _shortName ?? '';
  set shortName(String? val) => _shortName = val;

  bool hasShortName() => _shortName != null;

  // "invited" field.
  bool? _invited;
  bool get invited => _invited ?? false;
  set invited(bool? val) => _invited = val;

  bool hasInvited() => _invited != null;

  static ContactStruct fromMap(Map<String, dynamic> data) => ContactStruct(
        name: data['name'] as String?,
        phone: data['phone'] as String?,
        shortName: data['shortName'] as String?,
        invited: data['invited'] as bool?,
      );

  static ContactStruct? maybeFromMap(dynamic data) =>
      data is Map ? ContactStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'phone': _phone,
        'shortName': _shortName,
        'invited': _invited,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
        'shortName': serializeParam(
          _shortName,
          ParamType.String,
        ),
        'invited': serializeParam(
          _invited,
          ParamType.bool,
        ),
      }.withoutNulls;

  static ContactStruct fromSerializableMap(Map<String, dynamic> data) =>
      ContactStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
        shortName: deserializeParam(
          data['shortName'],
          ParamType.String,
          false,
        ),
        invited: deserializeParam(
          data['invited'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'ContactStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ContactStruct &&
        name == other.name &&
        phone == other.phone &&
        shortName == other.shortName &&
        invited == other.invited;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([name, phone, shortName, invited]);
}

ContactStruct createContactStruct({
  String? name,
  String? phone,
  String? shortName,
  bool? invited,
}) =>
    ContactStruct(
      name: name,
      phone: phone,
      shortName: shortName,
      invited: invited,
    );
