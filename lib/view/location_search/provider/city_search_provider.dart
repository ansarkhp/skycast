import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/models/city_location.dart';
import '../../../data/repositories/api/geocoding/geocoding_api_repo.dart';

part 'city_search_provider.g.dart';

Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
Future<List<CityLocation>> citySearch(Ref ref, String query) async {
  await Future.delayed(const Duration(milliseconds: 400));
  if (!ref.mounted) throw Exception('cancelled');
  return ref.read(geocodingApiRepoProvider).searchCities(query);
}
