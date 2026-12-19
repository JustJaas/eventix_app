import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/reservation_status.dart';
import 'package:eventix/domain/entities/ticket.dart';

class Reservation {
  const Reservation({
    required this.id,
    required this.event,
    required this.quantity,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    required this.tickets,
  });

  final String id;

  final Event event;

  final int quantity;

  final double totalPrice;

  final ReservationStatus status;

  final DateTime createdAt;

  final List<Ticket> tickets;

  bool get isPending => status == ReservationStatus.pending;

  bool get isConfirmed => status == ReservationStatus.confirmed;

  bool get isCancelled => status == ReservationStatus.cancelled;
}
