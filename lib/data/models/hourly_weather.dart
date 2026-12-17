import 'package:freezed_annotation/freezed_annotation.dart';

part 'hourly_weather.freezed.dart';
part 'hourly_weather.g.dart';

@freezed
@JsonSerializable()
class HourlyWeather with _$HourlyWeather {
  const HourlyWeather({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.isDay,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) =>
      _$HourlyWeatherFromJson(json);

  Map<String, dynamic> toJson() => _$HourlyWeatherToJson(this);

  @JsonKey(name: 'time')
  final DateTime time;
  @JsonKey(name: 'temperature_2m')
  final double temperature;
  @JsonKey(name: 'weather_code')
  final int weatherCode;
  @JsonKey(name: 'is_day', fromJson: _boolFromJson)
  final bool isDay;
}

bool _boolFromJson(Object? value) => value == true || value == 1;
