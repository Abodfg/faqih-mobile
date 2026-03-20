// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrderDeliveryTimelineStruct extends BaseStruct {
  OrderDeliveryTimelineStruct({
    DateTime? date,
    String? description,
    String? currentAddressOfPackage,
  })  : _date = date,
        _description = description,
        _currentAddressOfPackage = currentAddressOfPackage;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "CurrentAddressOfPackage" field.
  String? _currentAddressOfPackage;
  String get currentAddressOfPackage => _currentAddressOfPackage ?? '';
  set currentAddressOfPackage(String? val) => _currentAddressOfPackage = val;

  bool hasCurrentAddressOfPackage() => _currentAddressOfPackage != null;

  static OrderDeliveryTimelineStruct fromMap(Map<String, dynamic> data) =>
      OrderDeliveryTimelineStruct(
        date: data['date'] as DateTime?,
        description: data['description'] as String?,
        currentAddressOfPackage: data['CurrentAddressOfPackage'] as String?,
      );

  static OrderDeliveryTimelineStruct? maybeFromMap(dynamic data) => data is Map
      ? OrderDeliveryTimelineStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'description': _description,
        'CurrentAddressOfPackage': _currentAddressOfPackage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'CurrentAddressOfPackage': serializeParam(
          _currentAddressOfPackage,
          ParamType.String,
        ),
      }.withoutNulls;

  static OrderDeliveryTimelineStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      OrderDeliveryTimelineStruct(
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        currentAddressOfPackage: deserializeParam(
          data['CurrentAddressOfPackage'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'OrderDeliveryTimelineStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OrderDeliveryTimelineStruct &&
        date == other.date &&
        description == other.description &&
        currentAddressOfPackage == other.currentAddressOfPackage;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([date, description, currentAddressOfPackage]);
}

OrderDeliveryTimelineStruct createOrderDeliveryTimelineStruct({
  DateTime? date,
  String? description,
  String? currentAddressOfPackage,
}) =>
    OrderDeliveryTimelineStruct(
      date: date,
      description: description,
      currentAddressOfPackage: currentAddressOfPackage,
    );
