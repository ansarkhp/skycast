import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/location_service.dart';
import '../../../data/models/city_location.dart';
import '../../../data/models/weather_data.dart';
import '../../../data/provider/selected_location_provider.dart';
import '../../../data/repositories/api/weather/weather_api_repo.dart';
import '../../../data/repositories/db/weather_repo/weather_db_repo.dart';
import '../../../utils/exception/app_exception.dart';
import '../../../utils/helper/app_logger.dart';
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
    final weatherApiRepo = ref.read(weatherApiRepoProvider);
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
      weather = await weatherApiRepo.getWeather(location);
    } on AppException catch (e) {
      if (isLatest()) state = state.copyWith(errorMessage: e.toString());
      return;
    } catch (e, st) {
      appLogger.e('getWeather failed', error: e, stackTrace: st);
      if (isLatest()) {
        state = state.copyWith(errorMessage: NetworkErrorMessages.unknown);
      }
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
