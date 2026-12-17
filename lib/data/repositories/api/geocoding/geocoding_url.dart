import '../../../provider/network/api_url.dart';

class GeocodingUrl {
  static const String baseURL = AppUrls.geocodingBaseURL;

  static String search(String query) => Uri.parse('${baseURL}search')
      .replace(
        queryParameters: {
          'name': query,
          'count': '10',
          'language': 'en',
          'format': 'json',
        },
      )
      .toString();
}
