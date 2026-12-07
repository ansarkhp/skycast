import 'package:drift/drift.dart';

@DataClassName('HourlyWeatherEntry')
class HourlyWeatherCache extends Table {
  TextColumn get locationKey => text()();
  DateTimeColumn get time => dateTime()();
  RealColumn get temperature => real()();
  IntColumn get weatherCode => integer()();
  BoolColumn get isDay => boolean()();

  @override
  Set<Column> get primaryKey => {locationKey, time};
}
