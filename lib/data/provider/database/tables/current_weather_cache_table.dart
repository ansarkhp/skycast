import 'package:drift/drift.dart';

@DataClassName('CurrentWeatherEntry')
class CurrentWeatherCache extends Table {
  TextColumn get locationKey => text()();
  TextColumn get cityName => text()();
  RealColumn get temperature => real()();
  IntColumn get weatherCode => integer()();
  IntColumn get windSpeed => integer()();
  IntColumn get humidity => integer()();
  IntColumn get rainChance => integer().nullable()();
  BoolColumn get isDay => boolean()();
  IntColumn get utcOffsetSeconds => integer()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {locationKey};
}
