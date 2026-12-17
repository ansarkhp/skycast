import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skycast/data/provider/database/app_database.dart';
import 'package:skycast/data/repositories/db/weather_repo/weather_db_repo.dart';

import '../../../../fixtures/weather_fixture.dart';

void main() {
  late AppDatabase database;
  late WeatherDbRepo repo;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repo = WeatherDbRepo(database);
  });

  tearDown(() => database.close());

  test('get returns null when nothing is saved', () async {
    expect(await repo.get(london.cacheKey), isNull);
  });

  test('get returns the saved weather', () async {
    final weather = weatherFixture();

    await repo.save(london.cacheKey, weather);

    expect(await repo.get(london.cacheKey), weather);
  });

  test('saving again replaces the old weather', () async {
    await repo.save(london.cacheKey, weatherFixture());
    final newer = weatherFixture(temperature: 20);

    await repo.save(london.cacheKey, newer);

    expect(await repo.get(london.cacheKey), newer);
  });

  test('each city keeps its own weather', () async {
    final parisWeather = weatherFixture(cityName: 'Paris', temperature: 25);
    await repo.save(london.cacheKey, weatherFixture());
    await repo.save(paris.cacheKey, parisWeather);

    expect((await repo.get(london.cacheKey))?.cityName, 'London');
    expect(await repo.get(paris.cacheKey), parisWeather);
  });
}
