import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/infrastructure/errors/supabase_guard.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:eventix/infrastructure/mappers/event_mapper.dart';
import 'package:eventix/infrastructure/models/event_model.dart';
import 'package:eventix/domain/datasources/event_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show PostgrestFilterBuilder, PostgrestList, SupabaseClient;

class SupabaseEventDatasource implements EventDatasource {
  SupabaseEventDatasource(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Event>> fetchEvents(EventFilters filters) {
    return SupabaseGuard.run<List<Event>>(() async {
      PostgrestFilterBuilder<PostgrestList> query = _client
          .from('events')
          .select();

      final EventCategory? category = filters.category;
      if (category != null) {
        query = query.eq('category', category.value);
      }
      final String? city = filters.city;
      if (city != null) {
        query = query.eq('city', city);
      }

      final DateTime now = DateTime.now();
      final DateTime? day = filters.date;
      DateTime lower = now;
      DateTime? upper;
      if (day != null) {
        final DateTime start = DateTime(day.year, day.month, day.day);
        upper = DateTime(day.year, day.month, day.day + 1);
        lower = start.isAfter(now) ? start : now;
      }
      query = query.gte('starts_at', lower.toUtc().toIso8601String());
      if (upper != null) {
        query = query.lt('starts_at', upper.toUtc().toIso8601String());
      }

      final PostgrestList rows = await query.order(
        'starts_at',
        ascending: true,
      );
      return rows
          .map(
            (Map<String, dynamic> row) =>
                EventMapper.toEntity(EventModel.fromJson(row)),
          )
          .toList();
    });
  }

  @override
  Future<Event> fetchEvent(String id) {
    return SupabaseGuard.run<Event>(() async {
      final Map<String, dynamic>? row = await _client
          .from('events')
          .select()
          .eq('id', id)
          .maybeSingle();
      if (row == null) {
        throw const AppFailure('No se encontró el evento.');
      }
      return EventMapper.toEntity(EventModel.fromJson(row));
    });
  }

  @override
  Future<List<String>> fetchCities() {
    return SupabaseGuard.run<List<String>>(() async {
      final PostgrestList rows = await _client.from('events').select('city');
      final Set<String> cities = <String>{
        for (final Map<String, dynamic> row in rows) row['city'] as String,
      };
      return cities.toList()..sort();
    });
  }
}
