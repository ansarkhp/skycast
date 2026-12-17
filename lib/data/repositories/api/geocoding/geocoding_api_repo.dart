import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../models/city_location.dart';
import '../../../provider/network/http_request.dart';
import 'geocoding_url.dart';

part 'geocoding_api_repo.g.dart';

@riverpod
GeocodingApiRepo geocodingApiRepo(Ref ref) {
  return GeocodingApiRepo(NetworkApiService());
}

class GeocodingApiRepo {
  GeocodingApiRepo(this.network);

  final NetworkApiService network;

  Future<List<CityLocation>> searchCities(String query) async {
    final response = await network.getAPIResponse(
      GeocodingUrl.search(query),
      {},
      null,
    );
    return response.match(
      onSuccess: (success) {
        final data = success.response.data as Map<String, dynamic>;
        final results = data['results'] as List<dynamic>? ?? const [];
        return results
            .map((item) => CityLocation.fromJson(item as Map<String, dynamic>))
            .toList();
      },
      onFail: (fail) => throw fail.message,
    );
  }
}
