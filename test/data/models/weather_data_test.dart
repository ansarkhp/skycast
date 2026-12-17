import 'package:flutter_test/flutter_test.dart';
import 'package:skycast/data/models/weather_data.dart';

import '../../fixtures/weather_fixture.dart';

void main() {
  test('fromApi turns the API columns into hourly and daily rows', () {
    final weather = WeatherData.fromApi(weatherApiJson(), cityName: 'London');

    expect(weather.cityName, 'London');
    expect(weather.utcOffsetSeconds, 3600);
    expect(weather.current.temperature, 11.4);
    expect(weather.current.windSpeed, 10);
    expect(weather.current.rainChance, isNull);
    expect(weather.current.isDay, isTrue);
    expect(weather.hourly, hasLength(2));
    expect(weather.hourly.last.time, DateTime(2026, 1, 1, 11));
    expect(weather.hourly.last.temperature, 12);
    expect(weather.hourly.last.isDay, isFalse);
    expect(weather.daily, hasLength(2));
    expect(weather.daily.first.maxTemp, 14.5);
    expect(weather.daily.last.windSpeed, 0);
    expect(weather.daily.last.rainChance, 0);
  });

  test('toJson and fromJson give back the same weather', () {
    final weather = weatherFixture();

    expect(WeatherData.fromJson(weather.toJson()), weather);
  });

  test('upcomingHours starts from the current hour', () {
    final now = DateTime.now().toUtc();
    final hours = weatherFixture().upcomingHours;

    expect(hours, hasLength(6));
    expect(hours.first.time.hour, now.hour);
  });

  test('upcomingDays starts from today', () {
    final now = DateTime.now().toUtc();
    final days = weatherFixture().upcomingDays;

    expect(days, hasLength(7));
    expect(days.first.date, DateTime(now.year, now.month, now.day));
  });
}
