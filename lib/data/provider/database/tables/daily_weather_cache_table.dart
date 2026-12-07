import 'package:drift/drift.dart';

@DataClassName('DailyWeatherEntry')
class DailyWeatherCache extends Table {
  TextColumn get locationKey => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get weatherCode => integer()();
  RealColumn get maxTemp => real()();
  RealColumn get minTemp => real()();
  IntColumn get windSpeed => integer()();
  IntColumn get humidity => integer()();
  IntColumn get rainChance => integer()();

  @override
  Set<Column> get primaryKey => {locationKey, date};
}
