// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_db_repo.dart';

// ignore_for_file: type=lint
mixin _$WeatherDbRepoMixin on DatabaseAccessor<AppDatabase> {
  $CurrentWeatherCacheTable get currentWeatherCache =>
      attachedDatabase.currentWeatherCache;
  $HourlyWeatherCacheTable get hourlyWeatherCache =>
      attachedDatabase.hourlyWeatherCache;
  $DailyWeatherCacheTable get dailyWeatherCache =>
      attachedDatabase.dailyWeatherCache;
  WeatherDbRepoManager get managers => WeatherDbRepoManager(this);
}

class WeatherDbRepoManager {
  final _$WeatherDbRepoMixin _db;
  WeatherDbRepoManager(this._db);
  $$CurrentWeatherCacheTableTableManager get currentWeatherCache =>
      $$CurrentWeatherCacheTableTableManager(
        _db.attachedDatabase,
        _db.currentWeatherCache,
      );
  $$HourlyWeatherCacheTableTableManager get hourlyWeatherCache =>
      $$HourlyWeatherCacheTableTableManager(
        _db.attachedDatabase,
        _db.hourlyWeatherCache,
      );
  $$DailyWeatherCacheTableTableManager get dailyWeatherCache =>
      $$DailyWeatherCacheTableTableManager(
        _db.attachedDatabase,
        _db.dailyWeatherCache,
      );
}
