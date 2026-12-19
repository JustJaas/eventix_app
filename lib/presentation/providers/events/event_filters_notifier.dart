import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EventFiltersNotifier extends Notifier<EventFilters> {
  static final NotifierProvider<EventFiltersNotifier, EventFilters> provider =
      NotifierProvider<EventFiltersNotifier, EventFilters>(
        EventFiltersNotifier.new,
      );

  @override
  EventFilters build() => const EventFilters();

  void setCategory(EventCategory? category) {
    state = EventFilters(
      category: category,
      city: state.city,
      date: state.date,
    );
  }

  void setCity(String? city) {
    state = EventFilters(
      category: state.category,
      city: city,
      date: state.date,
    );
  }

  void setDate(DateTime? date) {
    state = EventFilters(
      category: state.category,
      city: state.city,
      date: date,
    );
  }

  void clear() {
    state = const EventFilters();
  }
}
