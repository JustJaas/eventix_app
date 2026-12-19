import 'package:eventix/domain/entities/event_category.dart';

class EventFilters {
  const EventFilters({this.category, this.city, this.date});

  final EventCategory? category;

  final String? city;

  final DateTime? date;

  bool get isActive => category != null || city != null || date != null;
}
