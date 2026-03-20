import '../database.dart';

class OrderGamesCardsAppsTable extends SupabaseTable<OrderGamesCardsAppsRow> {
  @override
  String get tableName => 'order-games-cards-apps';

  @override
  OrderGamesCardsAppsRow createRow(Map<String, dynamic> data) =>
      OrderGamesCardsAppsRow(data);
}

class OrderGamesCardsAppsRow extends SupabaseDataRow {
  OrderGamesCardsAppsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderGamesCardsAppsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get namePackeg => getField<String>('name-packeg');
  set namePackeg(String? value) => setField<String>('name-packeg', value);

  double? get priceYe => getField<double>('price-ye');
  set priceYe(double? value) => setField<double>('price-ye', value);

  double? get priceDollar => getField<double>('price-dollar');
  set priceDollar(double? value) => setField<double>('price-dollar', value);

  String? get pymentMethod => getField<String>('pyment-method');
  set pymentMethod(String? value) => setField<String>('pyment-method', value);

  int? get numberReff => getField<int>('number-reff');
  set numberReff(int? value) => setField<int>('number-reff', value);

  int? get cardNo => getField<int>('card-no');
  set cardNo(int? value) => setField<int>('card-no', value);

  String? get emailShahn => getField<String>('email-shahn');
  set emailShahn(String? value) => setField<String>('email-shahn', value);

  int? get mobile => getField<int>('mobile');
  set mobile(int? value) => setField<int>('mobile', value);

  String? get playerId => getField<String>('player-id');
  set playerId(String? value) => setField<String>('player-id', value);

  String? get zoneId => getField<String>('zone-id');
  set zoneId(String? value) => setField<String>('zone-id', value);

  String? get userId => getField<String>('user-id');
  set userId(String? value) => setField<String>('user-id', value);

  String? get userMobile => getField<String>('user-mobile');
  set userMobile(String? value) => setField<String>('user-mobile', value);

  bool? get api => getField<bool>('api');
  set api(bool? value) => setField<bool>('api', value);

  String? get type => getField<String>('TYPE');
  set type(String? value) => setField<String>('TYPE', value);
}
