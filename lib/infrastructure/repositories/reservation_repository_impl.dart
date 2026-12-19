import 'package:eventix/domain/datasources/reservation_datasource.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/domain/repositories/reservation_repository.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  ReservationRepositoryImpl(this._datasource);

  final ReservationDatasource _datasource;

  @override
  Future<List<Reservation>> fetchMine() => _datasource.fetchMine();

  @override
  Future<Reservation> fetchById(String id) => _datasource.fetchById(id);

  @override
  Future<String> reserve({required String eventId, required int quantity}) {
    return _datasource.reserve(eventId: eventId, quantity: quantity);
  }

  @override
  Future<void> confirm(String reservationId) {
    return _datasource.confirm(reservationId);
  }

  @override
  Future<void> cancel(String reservationId) {
    return _datasource.cancel(reservationId);
  }
}
