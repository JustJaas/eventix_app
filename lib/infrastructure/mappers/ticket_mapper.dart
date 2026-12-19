import 'package:eventix/domain/entities/ticket.dart';
import 'package:eventix/infrastructure/models/ticket_model.dart';

class TicketMapper {
  TicketMapper._();

  static Ticket toEntity(TicketModel model) {
    return Ticket(id: model.id, code: model.code);
  }
}
