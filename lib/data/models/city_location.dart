import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_location.freezed.dart';
part 'city_location.g.dart';

@freezed
@JsonSerializable()
class CityLocation with _$CityLocation {
  const CityLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.region,
    this.country,
  });

  factory CityLocation.fromJson(Map<String, dynamic> json) =>
      _$CityLocationFromJson(json);

  Map<String, dynamic> toJson() => _$CityLocationToJson(this);

  @override
  final String name;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey(name: 'admin1')
  final String? region;
  @override
  final String? country;

  String get subtitle => [region, country]
      .whereType<String>()
      .where((part) => part.isNotEmpty)
      .join(', ');

  String get cacheKey => '$latitude,$longitude';

  bool isSameAs(CityLocation? other) =>
      other != null &&
      other.latitude == latitude &&
      other.longitude == longitude;
}
