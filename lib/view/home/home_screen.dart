import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/daily_weather.dart';
import '../../data/models/hourly_weather.dart';
import '../../data/provider/temperature_unit_provider.dart';
import '../../router/app_router.dart';
import '../../utils/helper/temperature.dart';
import '../../utils/helper/weather_code.dart';
import 'provider/home_weather_notifier.dart';
import 'widget/home_app_bar.dart';
import 'widget/hourly_forecast_section.dart';
import 'widget/weather_stats_card.dart';
import 'widget/current_weather_hero.dart';

@RoutePage()
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeWeather = ref.watch(homeWeatherProvider);
    final unit = ref.watch(temperatureUnitProvider);
    final weather = homeWeather.weather;
    final current = weather?.current;
    final hours =
        weather?.upcomingHours.take(4).toList() ?? const <HourlyWeather>[];
    final days = weather?.upcomingDays ?? const <DailyWeather>[];
    final rain = current?.rainChance;

    final temperature = current == null
        ? '--°'
        : '${convertTemperature(current.temperature, unit)}°';
    final condition = current != null
        ? weatherDescription(current.weatherCode)
        : homeWeather.failed
        ? 'Unable to load weather'
        : 'Loading...';

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              HomeAppBar(
                cityName: homeWeather.cityName,
                onCityTap: () => appRouter.push(const LocationSearchRoute()),
              ),
              const SizedBox(height: 64),
              CurrentWeatherHero(
                temperature: temperature,
                condition: condition,
                weatherCode: current?.weatherCode,
                isDay: current?.isDay ?? true,
              ),
              const SizedBox(height: 24),
              WeatherStatsCard(
                wind: current == null ? '--' : '${current.windSpeed} km/h',
                humidity: current == null ? '--' : '${current.humidity}%',
                rain: rain == null ? '--' : '$rain%',
              ),
              const Spacer(),
              HourlyForecastSection(
                hours: hours,
                onSevenDaysTap: days.length < 2
                    ? null
                    : () => appRouter.push(SevenDaysRoute(days: days)),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
