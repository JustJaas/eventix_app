import 'package:eventix/domain/entities/event_category.dart';

class Event {
  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.city,
    required this.venue,
    required this.startsAt,
    required this.price,
    required this.capacity,
    required this.availableSeats,
  });

  final String id;

  final String title;

  final String description;

  final EventCategory category;

  final String city;

  final String venue;

  final DateTime startsAt;

  final double price;

  final int capacity;

  final int availableSeats;

  bool get isSoldOut => availableSeats <= 0;

  bool get isFree => price == 0;

  bool get hasStarted => !startsAt.isAfter(DateTime.now());
}
