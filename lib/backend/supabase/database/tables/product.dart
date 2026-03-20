import '../database.dart';

class ProductTable extends SupabaseTable<ProductRow> {
  @override
  String get tableName => 'Product';

  @override
  ProductRow createRow(Map<String, dynamic> data) => ProductRow(data);
}

class ProductRow extends SupabaseDataRow {
  ProductRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProductTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get productId => getField<String>('product_id');
  set productId(String? value) => setField<String>('product_id', value);

  bool? get popular => getField<bool>('popular');
  set popular(bool? value) => setField<bool>('popular', value);

  bool? get specialOffer => getField<bool>('special_offer');
  set specialOffer(bool? value) => setField<bool>('special_offer', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  int? get quantity => getField<int>('quantity');
  set quantity(int? value) => setField<int>('quantity', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get desPackage => getField<String>('DesPackage');
  set desPackage(String? value) => setField<String>('DesPackage', value);

  double? get price => getField<double>('price\$');
  set price(double? value) => setField<double>('price\$', value);

  double? get priceRial => getField<double>('priceRial');
  set priceRial(double? value) => setField<double>('priceRial', value);

  bool? get upcomming => getField<bool>('upcomming');
  set upcomming(bool? value) => setField<bool>('upcomming', value);

  DateTime? get bingDate => getField<DateTime>('BingDate');
  set bingDate(DateTime? value) => setField<DateTime>('BingDate', value);

  String? get note => getField<String>('Note');
  set note(String? value) => setField<String>('Note', value);

  String? get typeshahn => getField<String>('Typeshahn');
  set typeshahn(String? value) => setField<String>('Typeshahn', value);

  String? get country => getField<String>('country');
  set country(String? value) => setField<String>('country', value);

  String? get refoundMethod => getField<String>('refoundMethod');
  set refoundMethod(String? value) => setField<String>('refoundMethod', value);

  List<String> get img => getListField<String>('img');
  set img(List<String>? value) => setListField<String>('img', value);
}
