import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:eventix/presentation/providers/events/event_filters_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EventsNotifier extends AsyncNotifier<List<Event>> {
  static final AsyncNotifierProvider<EventsNotifier, List<Event>> provider =
      AsyncNotifierProvider<EventsNotifier, List<Event>>(EventsNotifier.new);

  @override
  Future<List<Event>> build() {
    final EventFilters filters = ref.watch(EventFiltersNotifier.provider);
    return ref.watch(AppProviders.eventRepository).fetchEvents(filters);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // El error queda reflejado en el estado y la pantalla lo muestra.
    }
  }
}
