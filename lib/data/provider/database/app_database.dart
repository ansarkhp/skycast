import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../repositories/db/weather_repo/weather_db_repo.dart';
import 'tables/current_weather_cache_table.dart';
import 'tables/daily_weather_cache_table.dart';
import 'tables/hourly_weather_cache_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  daos: [WeatherDbRepo],
  tables: [CurrentWeatherCache, HourlyWeatherCache, DailyWeatherCache],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'skycast'));

  @override
  int get schemaVersion => 1;
}
