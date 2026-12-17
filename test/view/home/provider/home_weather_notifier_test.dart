import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skycast/data/models/weather_data.dart';
import 'package:skycast/data/provider/selected_location_provider.dart';
import 'package:skycast/data/provider/sharedPreferences/shared_prefs_provider.dart';
import 'package:skycast/data/repositories/api/weather/weather_api_repo.dart';
import 'package:skycast/data/repositories/db/weather_repo/weather_db_repo.dart';
import 'package:skycast/utils/exception/app_exception.dart';
import 'package:skycast/view/home/provider/home_weather_notifier.dart';

import '../../../fixtures/fakes.dart';
import '../../../fixtures/weather_fixture.dart';

void main() {
  late FakeWeatherApiRepo api;
  late FakeWeatherDbRepo db;
  late ProviderContainer container;

  setUp(() async {
    api = FakeWeatherApiRepo(
      (location) async => weatherFixture(cityName: location.name),
    );
    db = FakeWeatherDbRepo();
    container = ProviderContainer.test(
      overrides: [
        weatherApiRepoProvider.overrideWithValue(api),
        weatherDbRepoProvider.overrideWithValue(db),
        sharedPrefsProvider.overrideWithValue(FakeSharedPrefs()),
      ],
    );
    await container.read(selectedLocationProvider.notifier).select(london);
  });

  test('loads the weather and saves it in the database', () async {
    container.read(homeWeatherProvider);
    await pumpEventQueue();

    final state = container.read(homeWeatherProvider);
    expect(state.cityName, 'London');
    expect(state.weather, isNotNull);
    expect(state.errorMessage, isNull);
    expect(db.saved[london.cacheKey], state.weather);
  });

  test('keeps the data and does not call the API again', () async {
    final firstScreen = container.listen(homeWeatherProvider, (_, _) {});
    await pumpEventQueue();
    firstScreen.close();
    await pumpEventQueue();

    final secondScreen = container.listen(homeWeatherProvider, (_, _) {});
    expect(secondScreen.read().weather, isNotNull);
    await pumpEventQueue();

    expect(api.calls, [london]);
  });

  test('shows the saved weather until the API answers', () async {
    final response = Completer<WeatherData>();
    final saved = weatherFixture(temperature: 5);
    final fresh = weatherFixture(temperature: 12);
    db.saved[london.cacheKey] = saved;
    api.onGet = (_) => response.future;

    container.read(homeWeatherProvider);
    await pumpEventQueue();
    expect(container.read(homeWeatherProvider).weather, saved);

    response.complete(fresh);
    await pumpEventQueue();
    expect(container.read(homeWeatherProvider).weather, fresh);
  });

  test('keeps the saved weather when the API fails', () async {
    final saved = weatherFixture();
    db.saved[london.cacheKey] = saved;
    api.onGet = (_) async =>
        throw NetworkException(NetworkErrorMessages.noInternet);

    container.read(homeWeatherProvider);
    await pumpEventQueue();

    final state = container.read(homeWeatherProvider);
    expect(state.weather, saved);
    expect(state.errorMessage, NetworkErrorMessages.noInternet);
  });

  test('loads the new city and ignores the old city\'s late answer', () async {
    final londonResponse = Completer<WeatherData>();
    api.onGet = (location) async => location == london
        ? await londonResponse.future
        : weatherFixture(cityName: location.name);
    container.listen(homeWeatherProvider, (_, _) {});
    await pumpEventQueue();

    await container.read(selectedLocationProvider.notifier).select(paris);
    await pumpEventQueue();
    londonResponse.complete(weatherFixture());
    await pumpEventQueue();

    final state = container.read(homeWeatherProvider);
    expect(state.cityName, 'Paris');
    expect(state.weather?.cityName, 'Paris');
    expect(api.calls, [london, paris]);
  });
}
