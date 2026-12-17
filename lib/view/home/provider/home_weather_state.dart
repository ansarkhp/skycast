import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/weather_data.dart';

part 'home_weather_state.freezed.dart';

@freezed
class HomeWeatherState with _$HomeWeatherState {
  const HomeWeatherState({
    required this.cityName,
    this.weather,
    this.errorMessage,
  });

  final String cityName;
  final WeatherData? weather;
  final String? errorMessage;
}
