import '../database.dart';

class AppsCardsGamesTable extends SupabaseTable<AppsCardsGamesRow> {
  @override
  String get tableName => 'APPS-CARDS-GAMES';

  @override
  AppsCardsGamesRow createRow(Map<String, dynamic> data) =>
      AppsCardsGamesRow(data);
}

class AppsCardsGamesRow extends SupabaseDataRow {
  AppsCardsGamesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AppsCardsGamesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('NAME');
  set name(String? value) => setField<String>('NAME', value);

  String? get description => getField<String>('DESCRIPTION');
  set description(String? value) => setField<String>('DESCRIPTION', value);

  String? get catogry => getField<String>('CATOGRY');
  set catogry(String? value) => setField<String>('CATOGRY', value);

  String? get img => getField<String>('IMG');
  set img(String? value) => setField<String>('IMG', value);
}
