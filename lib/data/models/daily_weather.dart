import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_weather.freezed.dart';
part 'daily_weather.g.dart';

@freezed
@JsonSerializable()
class DailyWeather with _$DailyWeather {
  const DailyWeather({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
    required this.windSpeed,
    required this.humidity,
    required this.rainChance,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) =>
      _$DailyWeatherFromJson(json);

  Map<String, dynamic> toJson() => _$DailyWeatherToJson(this);

  @JsonKey(name: 'time')
  final DateTime date;
  @JsonKey(name: 'weather_code')
  final int weatherCode;
  @JsonKey(name: 'temperature_2m_max')
  final double maxTemp;
  @JsonKey(name: 'temperature_2m_min')
  final double minTemp;
  @JsonKey(name: 'wind_speed_10m_max', fromJson: _intFromJson)
  final int windSpeed;
  @JsonKey(name: 'relative_humidity_2m_mean', fromJson: _intFromJson)
  final int humidity;
  @JsonKey(name: 'precipitation_probability_max', fromJson: _intFromJson)
  final int rainChance;
}

int _intFromJson(num? value) => (value ?? 0).round();
