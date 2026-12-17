import '../../../provider/network/api_url.dart';

class WeatherUrl {
  static const String baseURL = AppUrls.weatherBaseURL;

  static String forecast(double lat, double lon) =>
      Uri.parse('${baseURL}forecast')
          .replace(
            queryParameters: {
              'latitude': '$lat',
              'longitude': '$lon',
              'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m,precipitation_probability,is_day',
              'hourly': 'temperature_2m,weather_code,is_day',
              'forecast_hours': '24',
              'daily': 'weather_code,temperature_2m_max,temperature_2m_min,wind_speed_10m_max,precipitation_probability_max,relative_humidity_2m_mean',
              'forecast_days': '9',
              'timezone': 'auto',
            },
          )
          .toString();
}
