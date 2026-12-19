import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_filters.dart';

abstract class EventRepository {
  Future<List<Event>> fetchEvents(EventFilters filters);

  Future<Event> fetchEvent(String id);

  Future<List<String>> fetchCities();
}
