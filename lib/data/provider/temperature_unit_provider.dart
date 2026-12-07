import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../utils/helper/temperature.dart';
import 'sharedPreferences/pref_const.dart';
import 'sharedPreferences/shared_prefs_provider.dart';

part 'temperature_unit_provider.g.dart';

@Riverpod(keepAlive: true)
class TemperatureUnitNotifier extends _$TemperatureUnitNotifier {
  @override
  TemperatureUnit build() {
    final saved = ref
        .watch(sharedPrefsProvider)
        .getString(PrefConst.temperatureUnit);
    return TemperatureUnit.values.asNameMap()[saved] ??
        TemperatureUnit.celsius;
  }

  Future<void> setUnit(TemperatureUnit unit) async {
    state = unit;
    await ref
        .read(sharedPrefsProvider)
        .setString(PrefConst.temperatureUnit, unit.name);
  }
}
