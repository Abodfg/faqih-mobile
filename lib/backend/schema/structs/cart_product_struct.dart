// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartProductStruct extends BaseStruct {
  CartProductStruct({
    String? name,
    String? image,
    double? price,
    String? color,
    String? size,
    int? count,
    List<String>? sd,
  })  : _name = name,
        _image = image,
        _price = price,
        _color = color,
        _size = size,
        _count = count,
        _sd = sd;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "size" field.
  String? _size;
  String get size => _size ?? '';
  set size(String? val) => _size = val;

  bool hasSize() => _size != null;

  // "count" field.
  int? _count;
  int get count => _count ?? 0;
  set count(int? val) => _count = val;

  void incrementCount(int amount) => count = count + amount;

  bool hasCount() => _count != null;

  // "sd" field.
  List<String>? _sd;
  List<String> get sd => _sd ?? const [];
  set sd(List<String>? val) => _sd = val;

  void updateSd(Function(List<String>) updateFn) {
    updateFn(_sd ??= []);
  }

  bool hasSd() => _sd != null;

  static CartProductStruct fromMap(Map<String, dynamic> data) =>
      CartProductStruct(
        name: data['name'] as String?,
        image: data['image'] as String?,
        price: castToType<double>(data['price']),
        color: data['color'] as String?,
        size: data['size'] as String?,
        count: castToType<int>(data['count']),
        sd: getDataList(data['sd']),
      );

  static CartProductStruct? maybeFromMap(dynamic data) => data is Map
      ? CartProductStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'image': _image,
        'price': _price,
        'color': _color,
        'size': _size,
        'count': _count,
        'sd': _sd,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.double,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'size': serializeParam(
          _size,
          ParamType.String,
        ),
        'count': serializeParam(
          _count,
          ParamType.int,
        ),
        'sd': serializeParam(
          _sd,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static CartProductStruct fromSerializableMap(Map<String, dynamic> data) =>
      CartProductStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.double,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        size: deserializeParam(
          data['size'],
          ParamType.String,
          false,
        ),
        count: deserializeParam(
          data['count'],
          ParamType.int,
          false,
        ),
        sd: deserializeParam<String>(
          data['sd'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'CartProductStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CartProductStruct &&
        name == other.name &&
        image == other.image &&
        price == other.price &&
        color == other.color &&
        size == other.size &&
        count == other.count &&
        listEquality.equals(sd, other.sd);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([name, image, price, color, size, count, sd]);
}

CartProductStruct createCartProductStruct({
  String? name,
  String? image,
  double? price,
  String? color,
  String? size,
  int? count,
}) =>
    CartProductStruct(
      name: name,
      image: image,
      price: price,
      color: color,
      size: size,
      count: count,
    );
