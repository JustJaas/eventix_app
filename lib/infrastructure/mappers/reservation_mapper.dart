import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/domain/entities/reservation_status.dart';
import 'package:eventix/infrastructure/mappers/event_mapper.dart';
import 'package:eventix/infrastructure/mappers/ticket_mapper.dart';
import 'package:eventix/infrastructure/models/reservation_model.dart';

class ReservationMapper {
  ReservationMapper._();

  static Reservation toEntity(ReservationModel model) {
    return Reservation(
      id: model.id,
      event: EventMapper.toEntity(model.event),
      quantity: model.quantity,
      totalPrice: model.totalPrice,
      status: ReservationStatus.fromValue(model.status),
      createdAt: DateTime.parse(model.createdAt).toLocal(),
      tickets: model.tickets.map(TicketMapper.toEntity).toList(),
    );
  }
}
