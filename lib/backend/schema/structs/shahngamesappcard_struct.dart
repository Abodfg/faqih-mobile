// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ShahngamesappcardStruct extends BaseStruct {
  ShahngamesappcardStruct({
    double? amount,
    String? userid,
    String? mobile,
    String? actionType,
    String? status,
    String? errorCode,
    String? errorMessage,
    String? customRefrence,
    String? procRefrence,
    String? requstData,
    DateTime? uodateDate,
  })  : _amount = amount,
        _userid = userid,
        _mobile = mobile,
        _actionType = actionType,
        _status = status,
        _errorCode = errorCode,
        _errorMessage = errorMessage,
        _customRefrence = customRefrence,
        _procRefrence = procRefrence,
        _requstData = requstData,
        _uodateDate = uodateDate;

  // "amount" field.
  double? _amount;
  double get amount => _amount ?? 0.0;
  set amount(double? val) => _amount = val;

  void incrementAmount(double amount) => amount = amount + amount;

  bool hasAmount() => _amount != null;

  // "userid" field.
  String? _userid;
  String get userid => _userid ?? '';
  set userid(String? val) => _userid = val;

  bool hasUserid() => _userid != null;

  // "mobile" field.
  String? _mobile;
  String get mobile => _mobile ?? '';
  set mobile(String? val) => _mobile = val;

  bool hasMobile() => _mobile != null;

  // "action-type" field.
  String? _actionType;
  String get actionType => _actionType ?? '';
  set actionType(String? val) => _actionType = val;

  bool hasActionType() => _actionType != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "error-code" field.
  String? _errorCode;
  String get errorCode => _errorCode ?? '';
  set errorCode(String? val) => _errorCode = val;

  bool hasErrorCode() => _errorCode != null;

  // "error-message" field.
  String? _errorMessage;
  String get errorMessage => _errorMessage ?? '';
  set errorMessage(String? val) => _errorMessage = val;

  bool hasErrorMessage() => _errorMessage != null;

  // "custom-refrence" field.
  String? _customRefrence;
  String get customRefrence => _customRefrence ?? '';
  set customRefrence(String? val) => _customRefrence = val;

  bool hasCustomRefrence() => _customRefrence != null;

  // "proc-refrence" field.
  String? _procRefrence;
  String get procRefrence => _procRefrence ?? '';
  set procRefrence(String? val) => _procRefrence = val;

  bool hasProcRefrence() => _procRefrence != null;

  // "requst-data" field.
  String? _requstData;
  String get requstData => _requstData ?? '';
  set requstData(String? val) => _requstData = val;

  bool hasRequstData() => _requstData != null;

  // "uodate-date" field.
  DateTime? _uodateDate;
  DateTime? get uodateDate => _uodateDate;
  set uodateDate(DateTime? val) => _uodateDate = val;

  bool hasUodateDate() => _uodateDate != null;

  static ShahngamesappcardStruct fromMap(Map<String, dynamic> data) =>
      ShahngamesappcardStruct(
        amount: castToType<double>(data['amount']),
        userid: data['userid'] as String?,
        mobile: data['mobile'] as String?,
        actionType: data['action-type'] as String?,
        status: data['status'] as String?,
        errorCode: data['error-code'] as String?,
        errorMessage: data['error-message'] as String?,
        customRefrence: data['custom-refrence'] as String?,
        procRefrence: data['proc-refrence'] as String?,
        requstData: data['requst-data'] as String?,
        uodateDate: data['uodate-date'] as DateTime?,
      );

  static ShahngamesappcardStruct? maybeFromMap(dynamic data) => data is Map
      ? ShahngamesappcardStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'amount': _amount,
        'userid': _userid,
        'mobile': _mobile,
        'action-type': _actionType,
        'status': _status,
        'error-code': _errorCode,
        'error-message': _errorMessage,
        'custom-refrence': _customRefrence,
        'proc-refrence': _procRefrence,
        'requst-data': _requstData,
        'uodate-date': _uodateDate,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'amount': serializeParam(
          _amount,
          ParamType.double,
        ),
        'userid': serializeParam(
          _userid,
          ParamType.String,
        ),
        'mobile': serializeParam(
          _mobile,
          ParamType.String,
        ),
        'action-type': serializeParam(
          _actionType,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'error-code': serializeParam(
          _errorCode,
          ParamType.String,
        ),
        'error-message': serializeParam(
          _errorMessage,
          ParamType.String,
        ),
        'custom-refrence': serializeParam(
          _customRefrence,
          ParamType.String,
        ),
        'proc-refrence': serializeParam(
          _procRefrence,
          ParamType.String,
        ),
        'requst-data': serializeParam(
          _requstData,
          ParamType.String,
        ),
        'uodate-date': serializeParam(
          _uodateDate,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ShahngamesappcardStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ShahngamesappcardStruct(
        amount: deserializeParam(
          data['amount'],
          ParamType.double,
          false,
        ),
        userid: deserializeParam(
          data['userid'],
          ParamType.String,
          false,
        ),
        mobile: deserializeParam(
          data['mobile'],
          ParamType.String,
          false,
        ),
        actionType: deserializeParam(
          data['action-type'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        errorCode: deserializeParam(
          data['error-code'],
          ParamType.String,
          false,
        ),
        errorMessage: deserializeParam(
          data['error-message'],
          ParamType.String,
          false,
        ),
        customRefrence: deserializeParam(
          data['custom-refrence'],
          ParamType.String,
          false,
        ),
        procRefrence: deserializeParam(
          data['proc-refrence'],
          ParamType.String,
          false,
        ),
        requstData: deserializeParam(
          data['requst-data'],
          ParamType.String,
          false,
        ),
        uodateDate: deserializeParam(
          data['uodate-date'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ShahngamesappcardStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ShahngamesappcardStruct &&
        amount == other.amount &&
        userid == other.userid &&
        mobile == other.mobile &&
        actionType == other.actionType &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage &&
        customRefrence == other.customRefrence &&
        procRefrence == other.procRefrence &&
        requstData == other.requstData &&
        uodateDate == other.uodateDate;
  }

  @override
  int get hashCode => const ListEquality().hash([
        amount,
        userid,
        mobile,
        actionType,
        status,
        errorCode,
        errorMessage,
        customRefrence,
        procRefrence,
        requstData,
        uodateDate
      ]);
}

ShahngamesappcardStruct createShahngamesappcardStruct({
  double? amount,
  String? userid,
  String? mobile,
  String? actionType,
  String? status,
  String? errorCode,
  String? errorMessage,
  String? customRefrence,
  String? procRefrence,
  String? requstData,
  DateTime? uodateDate,
}) =>
    ShahngamesappcardStruct(
      amount: amount,
      userid: userid,
      mobile: mobile,
      actionType: actionType,
      status: status,
      errorCode: errorCode,
      errorMessage: errorMessage,
      customRefrence: customRefrence,
      procRefrence: procRefrence,
      requstData: requstData,
      uodateDate: uodateDate,
    );
