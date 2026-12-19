import 'package:eventix/infrastructure/models/event_model.dart';
import 'package:eventix/infrastructure/models/ticket_model.dart';

class ReservationModel {
  const ReservationModel({
    required this.id,
    required this.event,
    required this.quantity,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    required this.tickets,
  });

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> rawTickets =
        (json['tickets'] as List<dynamic>?) ?? <dynamic>[];
    return ReservationModel(
      id: json['id'] as String,
      event: EventModel.fromJson(json['events'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      totalPrice: (json['total_price'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
      tickets: rawTickets
          .map(
            (dynamic row) => TicketModel.fromJson(row as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  final String id;

  final EventModel event;

  final int quantity;

  final double totalPrice;

  final String status;

  final String createdAt;

  final List<TicketModel> tickets;
}
