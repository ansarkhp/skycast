import 'package:skycast/data/models/city_location.dart';
import 'package:skycast/data/models/current_weather.dart';
import 'package:skycast/data/models/daily_weather.dart';
import 'package:skycast/data/models/hourly_weather.dart';
import 'package:skycast/data/models/weather_data.dart';

const london = CityLocation(
  name: 'London',
  latitude: 51.5,
  longitude: -0.12,
  region: 'England',
  country: 'United Kingdom',
);
const paris = CityLocation(name: 'Paris', latitude: 48.85, longitude: 2.35);

WeatherData weatherFixture({
  String cityName = 'London',
  double temperature = 11,
}) {
  final now = DateTime.now().toUtc();
  return WeatherData(
    cityName: cityName,
    current: CurrentWeather(
      temperature: temperature,
      weatherCode: 0,
      windSpeed: 9,
      humidity: 60,
      rainChance: 20,
      isDay: true,
    ),
    hourly: [
      for (var i = -3; i < 6; i++)
        HourlyWeather(
          time: DateTime(now.year, now.month, now.day, now.hour + i),
          temperature: 15,
          weatherCode: 2,
          isDay: true,
        ),
    ],
    daily: [
      for (var i = -1; i < 7; i++)
        DailyWeather(
          date: DateTime(now.year, now.month, now.day + i),
          weatherCode: 61,
          maxTemp: 18,
          minTemp: 8,
          windSpeed: 12,
          humidity: 70,
          rainChance: 40,
        ),
    ],
    utcOffsetSeconds: 0,
    fetchedAt: DateTime(2026, 1, 1, 10),
  );
}

Map<String, dynamic> weatherApiJson() => {
  'utc_offset_seconds': 3600,
  'current': {
    'temperature_2m': 11.4,
    'weather_code': 3,
    'wind_speed_10m': 9.6,
    'relative_humidity_2m': 60,
    'precipitation_probability': null,
    'is_day': 1,
  },
  'hourly': {
    'time': ['2026-01-01T10:00', '2026-01-01T11:00'],
    'temperature_2m': [11.4, 12],
    'weather_code': [3, 61],
    'is_day': [1, 0],
  },
  'daily': {
    'time': ['2026-01-01', '2026-01-02'],
    'weather_code': [3, 61],
    'temperature_2m_max': [14.5, 15],
    'temperature_2m_min': [6, 7.5],
    'wind_speed_10m_max': [20.4, null],
    'relative_humidity_2m_mean': [70, 71],
    'precipitation_probability_max': [10, null],
  },
};
