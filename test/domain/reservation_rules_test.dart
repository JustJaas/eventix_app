import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/domain/rules/reservation_rules.dart';
import 'package:flutter_test/flutter_test.dart';

Event _event({int seats = 10, int daysAhead = 3}) {
  return Event(
    id: 'e1',
    title: 'Meetup',
    description: 'Charlas',
    category: EventCategory.tech,
    city: 'Lima',
    venue: 'Hub',
    startsAt: DateTime.now().add(Duration(days: daysAhead)),
    price: 12.5,
    capacity: 50,
    availableSeats: seats,
  );
}

void main() {
  test('maxFor limita a 6 o a los cupos disponibles', () {
    expect(ReservationRules.maxFor(_event(seats: 40)), 6);
    expect(ReservationRules.maxFor(_event(seats: 2)), 2);
  });

  test('un evento agotado no admite reservas', () {
    expect(ReservationRules.canReserve(_event(seats: 0)), isFalse);
  });

  test('un evento ya comenzado no admite reservas', () {
    expect(ReservationRules.canReserve(_event(daysAhead: -1)), isFalse);
  });

  test('un evento futuro con cupos admite reservas', () {
    expect(ReservationRules.canReserve(_event()), isTrue);
  });
}
