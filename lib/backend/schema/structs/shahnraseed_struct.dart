// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ShahnraseedStruct extends BaseStruct {
  ShahnraseedStruct({
    String? sno,
    String? sac,
    String? ofername,
    int? numberref,
    double? amt,
    double? coast,
    int? mt,
    int? sc,
    int? ac,
  })  : _sno = sno,
        _sac = sac,
        _ofername = ofername,
        _numberref = numberref,
        _amt = amt,
        _coast = coast,
        _mt = mt,
        _sc = sc,
        _ac = ac;

  // "sno" field.
  String? _sno;
  String get sno => _sno ?? '';
  set sno(String? val) => _sno = val;

  bool hasSno() => _sno != null;

  // "sac" field.
  String? _sac;
  String get sac => _sac ?? '';
  set sac(String? val) => _sac = val;

  bool hasSac() => _sac != null;

  // "ofername" field.
  String? _ofername;
  String get ofername => _ofername ?? '';
  set ofername(String? val) => _ofername = val;

  bool hasOfername() => _ofername != null;

  // "numberref" field.
  int? _numberref;
  int get numberref => _numberref ?? 0;
  set numberref(int? val) => _numberref = val;

  void incrementNumberref(int amount) => numberref = numberref + amount;

  bool hasNumberref() => _numberref != null;

  // "amt" field.
  double? _amt;
  double get amt => _amt ?? 0.0;
  set amt(double? val) => _amt = val;

  void incrementAmt(double amount) => amt = amt + amount;

  bool hasAmt() => _amt != null;

  // "coast" field.
  double? _coast;
  double get coast => _coast ?? 0.0;
  set coast(double? val) => _coast = val;

  void incrementCoast(double amount) => coast = coast + amount;

  bool hasCoast() => _coast != null;

  // "mt" field.
  int? _mt;
  int get mt => _mt ?? 0;
  set mt(int? val) => _mt = val;

  void incrementMt(int amount) => mt = mt + amount;

  bool hasMt() => _mt != null;

  // "sc" field.
  int? _sc;
  int get sc => _sc ?? 0;
  set sc(int? val) => _sc = val;

  void incrementSc(int amount) => sc = sc + amount;

  bool hasSc() => _sc != null;

  // "ac" field.
  int? _ac;
  int get ac => _ac ?? 0;
  set ac(int? val) => _ac = val;

  void incrementAc(int amount) => ac = ac + amount;

  bool hasAc() => _ac != null;

  static ShahnraseedStruct fromMap(Map<String, dynamic> data) =>
      ShahnraseedStruct(
        sno: data['sno'] as String?,
        sac: data['sac'] as String?,
        ofername: data['ofername'] as String?,
        numberref: castToType<int>(data['numberref']),
        amt: castToType<double>(data['amt']),
        coast: castToType<double>(data['coast']),
        mt: castToType<int>(data['mt']),
        sc: castToType<int>(data['sc']),
        ac: castToType<int>(data['ac']),
      );

  static ShahnraseedStruct? maybeFromMap(dynamic data) => data is Map
      ? ShahnraseedStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'sno': _sno,
        'sac': _sac,
        'ofername': _ofername,
        'numberref': _numberref,
        'amt': _amt,
        'coast': _coast,
        'mt': _mt,
        'sc': _sc,
        'ac': _ac,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'sno': serializeParam(
          _sno,
          ParamType.String,
        ),
        'sac': serializeParam(
          _sac,
          ParamType.String,
        ),
        'ofername': serializeParam(
          _ofername,
          ParamType.String,
        ),
        'numberref': serializeParam(
          _numberref,
          ParamType.int,
        ),
        'amt': serializeParam(
          _amt,
          ParamType.double,
        ),
        'coast': serializeParam(
          _coast,
          ParamType.double,
        ),
        'mt': serializeParam(
          _mt,
          ParamType.int,
        ),
        'sc': serializeParam(
          _sc,
          ParamType.int,
        ),
        'ac': serializeParam(
          _ac,
          ParamType.int,
        ),
      }.withoutNulls;

  static ShahnraseedStruct fromSerializableMap(Map<String, dynamic> data) =>
      ShahnraseedStruct(
        sno: deserializeParam(
          data['sno'],
          ParamType.String,
          false,
        ),
        sac: deserializeParam(
          data['sac'],
          ParamType.String,
          false,
        ),
        ofername: deserializeParam(
          data['ofername'],
          ParamType.String,
          false,
        ),
        numberref: deserializeParam(
          data['numberref'],
          ParamType.int,
          false,
        ),
        amt: deserializeParam(
          data['amt'],
          ParamType.double,
          false,
        ),
        coast: deserializeParam(
          data['coast'],
          ParamType.double,
          false,
        ),
        mt: deserializeParam(
          data['mt'],
          ParamType.int,
          false,
        ),
        sc: deserializeParam(
          data['sc'],
          ParamType.int,
          false,
        ),
        ac: deserializeParam(
          data['ac'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ShahnraseedStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ShahnraseedStruct &&
        sno == other.sno &&
        sac == other.sac &&
        ofername == other.ofername &&
        numberref == other.numberref &&
        amt == other.amt &&
        coast == other.coast &&
        mt == other.mt &&
        sc == other.sc &&
        ac == other.ac;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([sno, sac, ofername, numberref, amt, coast, mt, sc, ac]);
}

ShahnraseedStruct createShahnraseedStruct({
  String? sno,
  String? sac,
  String? ofername,
  int? numberref,
  double? amt,
  double? coast,
  int? mt,
  int? sc,
  int? ac,
}) =>
    ShahnraseedStruct(
      sno: sno,
      sac: sac,
      ofername: ofername,
      numberref: numberref,
      amt: amt,
      coast: coast,
      mt: mt,
      sc: sc,
      ac: ac,
    );
