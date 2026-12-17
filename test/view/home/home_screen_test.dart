import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skycast/data/provider/app_version_provider.dart';
import 'package:skycast/data/provider/sharedPreferences/pref_const.dart';
import 'package:skycast/data/provider/sharedPreferences/shared_prefs_provider.dart';
import 'package:skycast/data/repositories/api/weather/weather_api_repo.dart';
import 'package:skycast/data/repositories/db/weather_repo/weather_db_repo.dart';
import 'package:skycast/main.dart';
import 'package:skycast/router/app_router.dart';
import 'package:skycast/utils/exception/app_exception.dart';
import 'package:skycast/view/home/home_screen.dart';
import 'package:skycast/view/location_search/location_search_screen.dart';
import 'package:skycast/view/settings/settings_screen.dart';
import 'package:skycast/view/seven_days/seven_days_screen.dart';

import '../../fixtures/fakes.dart';
import '../../fixtures/weather_fixture.dart';

void main() {
  Widget app(FakeWeatherApiRepo api, {Widget child = const MyApp()}) =>
      ProviderScope(
        overrides: [
          weatherApiRepoProvider.overrideWithValue(api),
          weatherDbRepoProvider.overrideWithValue(FakeWeatherDbRepo()),
          appVersionProvider.overrideWith((ref) async => '1.0.0 (1)'),
          sharedPrefsProvider.overrideWithValue(
            FakeSharedPrefs({
              PrefConst.selectedLocation: jsonEncode(london.toJson()),
            }),
          ),
        ],
        child: child,
      );

  void usePhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('opening other screens and going back does not refetch', (
    tester,
  ) async {
    usePhoneSize(tester);
    final api = FakeWeatherApiRepo((_) async => weatherFixture());
    await tester.pumpWidget(app(api));
    await tester.pumpAndSettle();
    expect(find.text('11°'), findsOneWidget);

    final screens = <(PageRouteInfo, Type)>[
      (const SevenDaysRoute(), SevenDaysScreen),
      (const SettingsRoute(), SettingsScreen),
      (const LocationSearchRoute(), LocationSearchScreen),
    ];
    for (final (route, screen) in screens) {
      appRouter.push(route);
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget);

      appRouter.maybePop();
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsNothing);
      expect(find.text('11°'), findsOneWidget);
    }

    expect(api.calls, hasLength(1));
  });

  testWidgets('shows the error when there is no weather', (tester) async {
    usePhoneSize(tester);
    final api = FakeWeatherApiRepo(
      (_) async => throw NetworkException(NetworkErrorMessages.noInternet),
    );

    await tester.pumpWidget(
      app(api, child: const MaterialApp(home: HomeScreen())),
    );
    await tester.pumpAndSettle();

    expect(find.text(NetworkErrorMessages.noInternet), findsOneWidget);
  });
}
