import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/location_service.dart';
import '../../../data/datasources/weather_api_service.dart';
import '../../../data/models/city_location.dart';
import '../../../data/models/weather_data.dart';
import '../../../data/provider/selected_location_provider.dart';
import '../../../data/repositories/db/weather_repo/weather_db_repo.dart';
import 'home_weather_state.dart';

part 'home_weather_notifier.g.dart';

const _fallbackLocation = CityLocation(
  name: 'Kochi',
  latitude: 9.9312,
  longitude: 76.2673,
);
const _currentLocationKey = 'current';

@Riverpod(keepAlive: true)
class HomeWeatherNotifier extends _$HomeWeatherNotifier {
  int _requestId = 0;

  @override
  HomeWeatherState build() {
    final selected = ref.watch(selectedLocationProvider);
    Future.microtask(() => _load(selected));
    return HomeWeatherState(cityName: selected?.name ?? '--');
  }

  Future<void> _load(CityLocation? selected) async {
    final requestId = ++_requestId;
    bool isLatest() => requestId == _requestId;
    final weatherDbRepo = ref.read(weatherDbRepoProvider);
    final cacheKey = selected?.cacheKey ?? _currentLocationKey;

    final cached = await weatherDbRepo.get(cacheKey);
    if (!isLatest()) return;
    state = HomeWeatherState(
      cityName: cached?.cityName ?? selected?.name ?? '--',
      weather: cached,
    );

    final location = await _resolveLocation(selected);
    if (!isLatest()) return;
    state = state.copyWith(cityName: location.name);

    final WeatherData weather;
    try {
      weather = WeatherData.fromApi(
        await fetchWeather(location.latitude, location.longitude),
        cityName: location.name,
      );
    } catch (_) {
      if (isLatest()) state = state.copyWith(failed: true);
      return;
    }

    if (isLatest()) state = state.copyWith(weather: weather);
    await weatherDbRepo.save(cacheKey, weather);
  }

  Future<CityLocation> _resolveLocation(CityLocation? selected) async {
    if (selected != null) return selected;
    try {
      final position = await determinePosition();
      return CityLocation(
        name: await _placeName(position.latitude, position.longitude),
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (_) {
      return _fallbackLocation;
    }
  }

  Future<String> _placeName(double lat, double lon) async {
    try {
      return await getPlaceName(lat, lon) ?? 'Current location';
    } catch (_) {
      return 'Current location';
    }
  }
}
