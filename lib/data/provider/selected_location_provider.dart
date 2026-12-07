import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/city_location.dart';
import 'sharedPreferences/pref_const.dart';
import 'sharedPreferences/shared_prefs_provider.dart';

part 'selected_location_provider.g.dart';

@Riverpod(keepAlive: true)
class SelectedLocationNotifier extends _$SelectedLocationNotifier {
  @override
  CityLocation? build() {
    final saved = ref
        .watch(sharedPrefsProvider)
        .getString(PrefConst.selectedLocation);
    if (saved == null) return null;
    try {
      return CityLocation.fromJson(jsonDecode(saved) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> select(CityLocation city) async {
    state = city;
    await ref
        .read(sharedPrefsProvider)
        .setString(PrefConst.selectedLocation, jsonEncode(city.toJson()));
  }

  Future<void> useCurrentLocation() async {
    state = null;
    await ref.read(sharedPrefsProvider).remove(PrefConst.selectedLocation);
  }
}
