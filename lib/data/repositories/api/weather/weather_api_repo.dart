import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../models/city_location.dart';
import '../../../models/weather_data.dart';
import '../../../provider/network/http_request.dart';
import 'weather_url.dart';

part 'weather_api_repo.g.dart';

@riverpod
WeatherApiRepo weatherApiRepo(Ref ref) {
  return WeatherApiRepo(NetworkApiService());
}

class WeatherApiRepo {
  WeatherApiRepo(this.network);

  final NetworkApiService network;

  Future<WeatherData> getWeather(CityLocation location) async {
    final response = await network.getAPIResponse(
      WeatherUrl.forecast(location.latitude, location.longitude),
      {},
      null,
    );
    return response.match(
      onSuccess: (success) => WeatherData.fromApi(
        success.response.data as Map<String, dynamic>,
        cityName: location.name,
      ),
      onFail: (fail) => throw fail.message,
    );
  }
}
