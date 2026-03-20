import '../database.dart';

class ShipingAddressTable extends SupabaseTable<ShipingAddressRow> {
  @override
  String get tableName => 'shiping_address';

  @override
  ShipingAddressRow createRow(Map<String, dynamic> data) =>
      ShipingAddressRow(data);
}

class ShipingAddressRow extends SupabaseDataRow {
  ShipingAddressRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ShipingAddressTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get country => getField<String>('country');
  set country(String? value) => setField<String>('country', value);

  String? get zipCode => getField<String>('zip_code');
  set zipCode(String? value) => setField<String>('zip_code', value);

  String? get location => getField<String>('location');
  set location(String? value) => setField<String>('location', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  bool? get isdeafauladdress => getField<bool>('isdeafauladdress');
  set isdeafauladdress(bool? value) =>
      setField<bool>('isdeafauladdress', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get state => getField<String>('state');
  set state(String? value) => setField<String>('state', value);
}
