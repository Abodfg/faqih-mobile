import '../database.dart';

class PackagesGamesCardsAppsTable
    extends SupabaseTable<PackagesGamesCardsAppsRow> {
  @override
  String get tableName => 'PACKAGES-GAMES-CARDS-APPS';

  @override
  PackagesGamesCardsAppsRow createRow(Map<String, dynamic> data) =>
      PackagesGamesCardsAppsRow(data);
}

class PackagesGamesCardsAppsRow extends SupabaseDataRow {
  PackagesGamesCardsAppsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PackagesGamesCardsAppsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get mainname => getField<String>('mainname');
  set mainname(String? value) => setField<String>('mainname', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get priceYE => getField<double>('price-YE');
  set priceYE(double? value) => setField<double>('price-YE', value);

  double? get priceDOLLAR => getField<double>('price-DOLLAR');
  set priceDOLLAR(double? value) => setField<double>('price-DOLLAR', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  int? get serviseNo => getField<int>('servise-no');
  set serviseNo(int? value) => setField<int>('servise-no', value);

  String? get pTime => getField<String>('p-time');
  set pTime(String? value) => setField<String>('p-time', value);

  String? get plyerId => getField<String>('plyer-id');
  set plyerId(String? value) => setField<String>('plyer-id', value);

  String? get zoneId => getField<String>('zone_id');
  set zoneId(String? value) => setField<String>('zone_id', value);

  String? get mobile => getField<String>('mobile');
  set mobile(String? value) => setField<String>('mobile', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get cardNo => getField<String>('card-no');
  set cardNo(String? value) => setField<String>('card-no', value);

  String? get serverName => getField<String>('server-name');
  set serverName(String? value) => setField<String>('server-name', value);

  bool? get api => getField<bool>('api');
  set api(bool? value) => setField<bool>('api', value);

  double? get reward => getField<double>('reward');
  set reward(double? value) => setField<double>('reward', value);
}
