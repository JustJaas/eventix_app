import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/domain/entities/reservation_status.dart';
import 'package:eventix/infrastructure/mappers/event_mapper.dart';
import 'package:eventix/infrastructure/mappers/reservation_mapper.dart';
import 'package:eventix/infrastructure/models/event_model.dart';
import 'package:eventix/infrastructure/models/reservation_model.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _eventJson() {
  return <String, dynamic>{
    'id': 'e1',
    'title': 'Meetup',
    'description': 'Charlas',
    'category': 'tech',
    'city': 'Lima',
    'venue': 'Hub',
    'starts_at': DateTime.now()
        .add(const Duration(days: 3))
        .toUtc()
        .toIso8601String(),
    'price': 12.5,
    'capacity': 50,
    'available_seats': 10,
  };
}

void main() {
  test('EventMapper convierte el modelo en la entidad', () {
    final Event event = EventMapper.toEntity(EventModel.fromJson(_eventJson()));
    expect(event.category, EventCategory.tech);
    expect(event.price, 12.5);
    expect(event.isSoldOut, isFalse);
    expect(event.hasStarted, isFalse);
  });

  test('ReservationMapper lee evento y tickets anidados', () {
    final Reservation reservation = ReservationMapper.toEntity(
      ReservationModel.fromJson(<String, dynamic>{
        'id': 'r1',
        'quantity': 2,
        'total_price': 25,
        'status': 'confirmed',
        'created_at': DateTime.now().toUtc().toIso8601String(),
        'events': _eventJson(),
        'tickets': <Map<String, dynamic>>[
          <String, dynamic>{'id': 't1', 'code': 'ABC123'},
          <String, dynamic>{'id': 't2', 'code': 'DEF456'},
        ],
      }),
    );
    expect(reservation.status, ReservationStatus.confirmed);
    expect(reservation.tickets.length, 2);
    expect(reservation.isConfirmed, isTrue);
  });
}
