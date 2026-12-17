import 'package:freezed_annotation/freezed_annotation.dart';

import 'current_weather.dart';
import 'daily_weather.dart';
import 'hourly_weather.dart';

part 'weather_data.freezed.dart';
part 'weather_data.g.dart';

@freezed
@JsonSerializable(explicitToJson: true)
class WeatherData with _$WeatherData {
  const WeatherData({
    required this.cityName,
    required this.current,
    required this.hourly,
    required this.daily,
    required this.utcOffsetSeconds,
    required this.fetchedAt,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) =>
      _$WeatherDataFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherDataToJson(this);

  factory WeatherData.fromApi(
    Map<String, dynamic> data, {
    required String cityName,
  }) => WeatherData.fromJson({
    ...data,
    'hourly': _rowsFromColumns(data['hourly'] as Map<String, dynamic>),
    'daily': _rowsFromColumns(data['daily'] as Map<String, dynamic>),
    'city_name': cityName,
    'fetched_at': DateTime.now().toIso8601String(),
  });

  @JsonKey(name: 'city_name')
  final String cityName;
  @JsonKey(name: 'current')
  final CurrentWeather current;
  @JsonKey(name: 'hourly')
  final List<HourlyWeather> hourly;
  @JsonKey(name: 'daily')
  final List<DailyWeather> daily;
  @JsonKey(name: 'utc_offset_seconds', defaultValue: 0)
  final int utcOffsetSeconds;
  @JsonKey(name: 'fetched_at')
  final DateTime fetchedAt;

  DateTime get _locationNow =>
      DateTime.now().toUtc().add(Duration(seconds: utcOffsetSeconds));

  List<HourlyWeather> get upcomingHours {
    final now = _locationNow;
    final hourAgo = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour - 1,
      now.minute,
    );
    return hourly.where((h) => h.time.isAfter(hourAgo)).toList();
  }

  List<DailyWeather> get upcomingDays {
    final now = _locationNow;
    final today = DateTime(now.year, now.month, now.day);
    return daily.where((d) => !d.date.isBefore(today)).toList();
  }
}

List<Map<String, dynamic>> _rowsFromColumns(Map<String, dynamic> columns) =>
    List.generate(
      (columns['time'] as List).length,
      (i) => {
        for (final column in columns.entries)
          column.key: (column.value as List)[i],
      },
    );
