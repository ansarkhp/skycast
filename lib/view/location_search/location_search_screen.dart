import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/city_location.dart';
import '../../data/provider/selected_location_provider.dart';
import '../../router/app_router.dart';
import '../../utils/exception/app_exception.dart';
import 'provider/city_search_provider.dart';
import 'widget/city_result_tile.dart';
import 'widget/location_search_bar.dart';

@RoutePage()
class LocationSearchScreen extends ConsumerStatefulWidget {
  const LocationSearchScreen({super.key});

  @override
  ConsumerState<LocationSearchScreen> createState() =>
      _LocationSearchScreenState();
}

class _LocationSearchScreenState extends ConsumerState<LocationSearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) => setState(() => _query = value.trim());

  void _clear() {
    _controller.clear();
    _onChanged('');
  }

  void _selectCity(CityLocation city) {
    ref.read(selectedLocationProvider.notifier).select(city);
    appRouter.maybePop();
  }

  void _useCurrentLocation() {
    ref.read(selectedLocationProvider.notifier).useCurrentLocation();
    appRouter.maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final selected = ref.watch(selectedLocationProvider);
    final search = _query.length >= 2
        ? ref.watch(citySearchProvider(_query))
        : null;

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              LocationSearchBar(
                controller: _controller,
                onChanged: _onChanged,
                onClear: _clear,
              ),
              const SizedBox(height: 16),
              CityResultTile(
                icon: Icons.my_location,
                title: 'Use current location',
                selected: selected == null,
                onTap: _useCurrentLocation,
              ),
              const Divider(color: Colors.white10, height: 16),
              Expanded(child: _buildResults(search, selected)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResults(
    AsyncValue<List<CityLocation>>? search,
    CityLocation? selected,
  ) {
    if (search == null) return const SizedBox.shrink();
    return search.when(
      loading: () =>
          _centered(const CircularProgressIndicator(color: Colors.white54)),
      error: (error, _) => _centered(
        _message(
          error is AppException
              ? error.toString()
              : NetworkErrorMessages.unknown,
        ),
      ),
      data: (results) {
        if (results.isEmpty) {
          return _centered(_message('No cities found for "$_query"'));
        }
        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (_, i) {
            final city = results[i];
            return CityResultTile(
              icon: Icons.location_city,
              title: city.name,
              subtitle: city.subtitle,
              selected: city.isSameAs(selected),
              onTap: () => _selectCity(city),
            );
          },
        );
      },
    );
  }

  Widget _centered(Widget child) => Padding(
    padding: const EdgeInsets.only(top: 32),
    child: Align(alignment: Alignment.topCenter, child: child),
  );

  Widget _message(String text) => Text(
    text,
    textAlign: TextAlign.center,
    style: const TextStyle(color: Colors.white54, fontSize: 14),
  );
}
