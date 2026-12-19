import 'package:eventix/domain/entities/reservation.dart';

abstract class ReservationDatasource {
  Future<List<Reservation>> fetchMine();

  Future<Reservation> fetchById(String id);

  Future<String> reserve({required String eventId, required int quantity});

  Future<void> confirm(String reservationId);

  Future<void> cancel(String reservationId);
}
