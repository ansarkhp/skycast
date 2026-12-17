import 'package:freezed_annotation/freezed_annotation.dart';

part 'current_weather.freezed.dart';
part 'current_weather.g.dart';

@freezed
@JsonSerializable()
class CurrentWeather with _$CurrentWeather {
  const CurrentWeather({
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
    required this.humidity,
    required this.rainChance,
    required this.isDay,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentWeatherToJson(this);

  @JsonKey(name: 'temperature_2m')
  final double temperature;
  @JsonKey(name: 'weather_code')
  final int weatherCode;
  @JsonKey(name: 'wind_speed_10m', fromJson: _intFromJson)
  final int windSpeed;
  @JsonKey(name: 'relative_humidity_2m', fromJson: _intFromJson)
  final int humidity;
  @JsonKey(name: 'precipitation_probability', fromJson: _nullableIntFromJson)
  final int? rainChance;
  @JsonKey(name: 'is_day', fromJson: _boolFromJson)
  final bool isDay;
}

int _intFromJson(num value) => value.round();

int? _nullableIntFromJson(num? value) => value?.round();

bool _boolFromJson(Object? value) => value == true || value == 1;
