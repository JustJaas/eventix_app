import 'package:eventix/domain/datasources/event_datasource.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:eventix/domain/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl(this._datasource);

  final EventDatasource _datasource;

  @override
  Future<List<Event>> fetchEvents(EventFilters filters) {
    return _datasource.fetchEvents(filters);
  }

  @override
  Future<Event> fetchEvent(String id) => _datasource.fetchEvent(id);

  @override
  Future<List<String>> fetchCities() => _datasource.fetchCities();
}
