import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/geocoding_api_service.dart';
import '../../../data/models/city_location.dart';

part 'city_search_provider.g.dart';

Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
Future<List<CityLocation>> citySearch(Ref ref, String query) async {
  await Future.delayed(const Duration(milliseconds: 400));
  if (!ref.mounted) throw Exception('cancelled');
  return searchCities(query);
}
