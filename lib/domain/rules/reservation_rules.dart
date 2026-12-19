import 'package:eventix/domain/entities/event.dart';

class ReservationRules {
  ReservationRules._();

  static const int maxTicketsPerReservation = 6;

  static int maxFor(Event event) {
    return event.availableSeats < maxTicketsPerReservation
        ? event.availableSeats
        : maxTicketsPerReservation;
  }

  static bool canReserve(Event event) {
    return !event.isSoldOut && !event.hasStarted;
  }
}
