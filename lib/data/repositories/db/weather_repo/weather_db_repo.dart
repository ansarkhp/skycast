import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../utils/helper/app_logger.dart';
import '../../../models/current_weather.dart';
import '../../../models/daily_weather.dart';
import '../../../models/hourly_weather.dart';
import '../../../models/weather_data.dart';
import '../../../provider/database/app_database.dart';
import '../../../provider/database/database_provider.dart';
import '../../../provider/database/tables/current_weather_cache_table.dart';
import '../../../provider/database/tables/daily_weather_cache_table.dart';
import '../../../provider/database/tables/hourly_weather_cache_table.dart';

part 'weather_db_repo.g.dart';

final weatherDbRepoProvider = Provider<WeatherDbRepo>(
  (ref) => WeatherDbRepo(ref.watch(appDatabaseProvider)),
);

@DriftAccessor(
  tables: [CurrentWeatherCache, HourlyWeatherCache, DailyWeatherCache],
)
class WeatherDbRepo extends DatabaseAccessor<AppDatabase>
    with _$WeatherDbRepoMixin {
  WeatherDbRepo(super.attachedDatabase);

  Future<void> save(String locationKey, WeatherData weather) async {
    try {
      await transaction(() async {
        await into(currentWeatherCache).insertOnConflictUpdate(
          CurrentWeatherCacheCompanion.insert(
            locationKey: locationKey,
            cityName: weather.cityName,
            temperature: weather.current.temperature,
            weatherCode: weather.current.weatherCode,
            windSpeed: weather.current.windSpeed,
            humidity: weather.current.humidity,
            rainChance: Value(weather.current.rainChance),
            isDay: weather.current.isDay,
            utcOffsetSeconds: weather.utcOffsetSeconds,
            fetchedAt: weather.fetchedAt,
          ),
        );
        await (delete(
          hourlyWeatherCache,
        )..where((t) => t.locationKey.equals(locationKey))).go();
        await (delete(
          dailyWeatherCache,
        )..where((t) => t.locationKey.equals(locationKey))).go();
        await batch((batch) {
          batch.insertAll(hourlyWeatherCache, [
            for (final hour in weather.hourly)
              HourlyWeatherCacheCompanion.insert(
                locationKey: locationKey,
                time: hour.time,
                temperature: hour.temperature,
                weatherCode: hour.weatherCode,
                isDay: hour.isDay,
              ),
          ]);
          batch.insertAll(dailyWeatherCache, [
            for (final day in weather.daily)
              DailyWeatherCacheCompanion.insert(
                locationKey: locationKey,
                date: day.date,
                weatherCode: day.weatherCode,
                maxTemp: day.maxTemp,
                minTemp: day.minTemp,
                windSpeed: day.windSpeed,
                humidity: day.humidity,
                rainChance: day.rainChance,
              ),
          ]);
        });
      });
      appLogger.i(
        'WeatherDbRepo.save ✓ $locationKey (${weather.hourly.length} hours, ${weather.daily.length} days)',
      );
    } catch (e, st) {
      appLogger.e('WeatherDbRepo.save ✗ $locationKey', error: e, stackTrace: st);
    }
  }

  Future<WeatherData?> get(String locationKey) async {
    try {
      final current = await (select(
        currentWeatherCache,
      )..where((t) => t.locationKey.equals(locationKey))).getSingleOrNull();
      if (current == null) return null;

      final hourly =
          await (select(hourlyWeatherCache)
                ..where((t) => t.locationKey.equals(locationKey))
                ..orderBy([(t) => OrderingTerm.asc(t.time)]))
              .get();
      final daily =
          await (select(dailyWeatherCache)
                ..where((t) => t.locationKey.equals(locationKey))
                ..orderBy([(t) => OrderingTerm.asc(t.date)]))
              .get();

      return WeatherData(
        cityName: current.cityName,
        current: CurrentWeather(
          temperature: current.temperature,
          weatherCode: current.weatherCode,
          windSpeed: current.windSpeed,
          humidity: current.humidity,
          rainChance: current.rainChance,
          isDay: current.isDay,
        ),
        hourly: [
          for (final row in hourly)
            HourlyWeather(
              time: row.time,
              temperature: row.temperature,
              weatherCode: row.weatherCode,
              isDay: row.isDay,
            ),
        ],
        daily: [
          for (final row in daily)
            DailyWeather(
              date: row.date,
              weatherCode: row.weatherCode,
              maxTemp: row.maxTemp,
              minTemp: row.minTemp,
              windSpeed: row.windSpeed,
              humidity: row.humidity,
              rainChance: row.rainChance,
            ),
        ],
        utcOffsetSeconds: current.utcOffsetSeconds,
        fetchedAt: current.fetchedAt,
      );
    } catch (e, st) {
      appLogger.e('WeatherDbRepo.get ✗ $locationKey', error: e, stackTrace: st);
      return null;
    }
  }
}
