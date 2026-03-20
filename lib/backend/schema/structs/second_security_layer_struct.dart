// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SecondSecurityLayerStruct extends BaseStruct {
  SecondSecurityLayerStruct({
    bool? enable,
    bool? userEnabled,
    bool? pinCodeIsEnabled,
    bool? biometricIsEnabled,
  })  : _enable = enable,
        _userEnabled = userEnabled,
        _pinCodeIsEnabled = pinCodeIsEnabled,
        _biometricIsEnabled = biometricIsEnabled;

  // "enable" field.
  bool? _enable;
  bool get enable => _enable ?? false;
  set enable(bool? val) => _enable = val;

  bool hasEnable() => _enable != null;

  // "userEnabled" field.
  bool? _userEnabled;
  bool get userEnabled => _userEnabled ?? false;
  set userEnabled(bool? val) => _userEnabled = val;

  bool hasUserEnabled() => _userEnabled != null;

  // "pinCodeIsEnabled" field.
  bool? _pinCodeIsEnabled;
  bool get pinCodeIsEnabled => _pinCodeIsEnabled ?? false;
  set pinCodeIsEnabled(bool? val) => _pinCodeIsEnabled = val;

  bool hasPinCodeIsEnabled() => _pinCodeIsEnabled != null;

  // "BiometricIsEnabled" field.
  bool? _biometricIsEnabled;
  bool get biometricIsEnabled => _biometricIsEnabled ?? false;
  set biometricIsEnabled(bool? val) => _biometricIsEnabled = val;

  bool hasBiometricIsEnabled() => _biometricIsEnabled != null;

  static SecondSecurityLayerStruct fromMap(Map<String, dynamic> data) =>
      SecondSecurityLayerStruct(
        enable: data['enable'] as bool?,
        userEnabled: data['userEnabled'] as bool?,
        pinCodeIsEnabled: data['pinCodeIsEnabled'] as bool?,
        biometricIsEnabled: data['BiometricIsEnabled'] as bool?,
      );

  static SecondSecurityLayerStruct? maybeFromMap(dynamic data) => data is Map
      ? SecondSecurityLayerStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'enable': _enable,
        'userEnabled': _userEnabled,
        'pinCodeIsEnabled': _pinCodeIsEnabled,
        'BiometricIsEnabled': _biometricIsEnabled,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'enable': serializeParam(
          _enable,
          ParamType.bool,
        ),
        'userEnabled': serializeParam(
          _userEnabled,
          ParamType.bool,
        ),
        'pinCodeIsEnabled': serializeParam(
          _pinCodeIsEnabled,
          ParamType.bool,
        ),
        'BiometricIsEnabled': serializeParam(
          _biometricIsEnabled,
          ParamType.bool,
        ),
      }.withoutNulls;

  static SecondSecurityLayerStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      SecondSecurityLayerStruct(
        enable: deserializeParam(
          data['enable'],
          ParamType.bool,
          false,
        ),
        userEnabled: deserializeParam(
          data['userEnabled'],
          ParamType.bool,
          false,
        ),
        pinCodeIsEnabled: deserializeParam(
          data['pinCodeIsEnabled'],
          ParamType.bool,
          false,
        ),
        biometricIsEnabled: deserializeParam(
          data['BiometricIsEnabled'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'SecondSecurityLayerStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SecondSecurityLayerStruct &&
        enable == other.enable &&
        userEnabled == other.userEnabled &&
        pinCodeIsEnabled == other.pinCodeIsEnabled &&
        biometricIsEnabled == other.biometricIsEnabled;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([enable, userEnabled, pinCodeIsEnabled, biometricIsEnabled]);
}

SecondSecurityLayerStruct createSecondSecurityLayerStruct({
  bool? enable,
  bool? userEnabled,
  bool? pinCodeIsEnabled,
  bool? biometricIsEnabled,
}) =>
    SecondSecurityLayerStruct(
      enable: enable,
      userEnabled: userEnabled,
      pinCodeIsEnabled: pinCodeIsEnabled,
      biometricIsEnabled: biometricIsEnabled,
    );
