import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skycast/data/models/city_location.dart';
import 'package:skycast/data/models/weather_data.dart';
import 'package:skycast/data/repositories/api/weather/weather_api_repo.dart';
import 'package:skycast/data/repositories/db/weather_repo/weather_db_repo.dart';

class FakeWeatherApiRepo extends Fake implements WeatherApiRepo {
  FakeWeatherApiRepo(this.onGet);

  Future<WeatherData> Function(CityLocation location) onGet;
  final List<CityLocation> calls = [];

  @override
  Future<WeatherData> getWeather(CityLocation location) {
    calls.add(location);
    return onGet(location);
  }
}

class FakeWeatherDbRepo extends Fake implements WeatherDbRepo {
  final Map<String, WeatherData> saved = {};

  @override
  Future<WeatherData?> get(String locationKey) async => saved[locationKey];

  @override
  Future<void> save(String locationKey, WeatherData weather) async =>
      saved[locationKey] = weather;
}

class FakeSharedPrefs extends Fake implements SharedPreferencesWithCache {
  FakeSharedPrefs([Map<String, String>? values]) : values = values ?? {};

  final Map<String, String> values;

  @override
  String? getString(String key) => values[key];

  @override
  Future<void> setString(String key, String value) async => values[key] = value;

  @override
  Future<void> remove(String key) async => values.remove(key);
}
