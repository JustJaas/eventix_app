import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CitiesProvider {
  CitiesProvider._();

  static final FutureProvider<List<String>> provider =
      FutureProvider<List<String>>(
        (Ref ref) => ref.watch(AppProviders.eventRepository).fetchCities(),
      );
}
