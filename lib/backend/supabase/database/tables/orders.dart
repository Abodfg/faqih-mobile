import '../database.dart';

class OrdersTable extends SupabaseTable<OrdersRow> {
  @override
  String get tableName => 'orders';

  @override
  OrdersRow createRow(Map<String, dynamic> data) => OrdersRow(data);
}

class OrdersRow extends SupabaseDataRow {
  OrdersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrdersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get nameproduct => getField<String>('nameproduct');
  set nameproduct(String? value) => setField<String>('nameproduct', value);

  String? get desProduct => getField<String>('des-product');
  set desProduct(String? value) => setField<String>('des-product', value);

  double? get priceYemeni => getField<double>('price-yemeni');
  set priceYemeni(double? value) => setField<double>('price-yemeni', value);

  double? get priceDollar => getField<double>('price-dollar');
  set priceDollar(double? value) => setField<double>('price-dollar', value);

  String? get nameClint => getField<String>('name-clint');
  set nameClint(String? value) => setField<String>('name-clint', value);

  String? get numberClint => getField<String>('number-clint');
  set numberClint(String? value) => setField<String>('number-clint', value);

  int? get orderNumber => getField<int>('order-number');
  set orderNumber(int? value) => setField<int>('order-number', value);

  String? get addressClint => getField<String>('address-clint');
  set addressClint(String? value) => setField<String>('address-clint', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get payMethod => getField<String>('pay-method');
  set payMethod(String? value) => setField<String>('pay-method', value);

  String? get statuse => getField<String>('STATUSE');
  set statuse(String? value) => setField<String>('STATUSE', value);
}
