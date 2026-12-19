import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/infrastructure/errors/supabase_guard.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/infrastructure/mappers/reservation_mapper.dart';
import 'package:eventix/infrastructure/models/reservation_model.dart';
import 'package:eventix/domain/datasources/reservation_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show PostgrestList, SupabaseClient;

class SupabaseReservationDatasource implements ReservationDatasource {
  SupabaseReservationDatasource(this._client);

  final SupabaseClient _client;

  static const String _select = '*, events(*), tickets(*)';

  @override
  Future<List<Reservation>> fetchMine() {
    return SupabaseGuard.run<List<Reservation>>(() async {
      final PostgrestList rows = await _client
          .from('reservations')
          .select(_select)
          .order('created_at', ascending: false);
      return rows
          .map(
            (Map<String, dynamic> row) =>
                ReservationMapper.toEntity(ReservationModel.fromJson(row)),
          )
          .toList();
    });
  }

  @override
  Future<Reservation> fetchById(String id) {
    return SupabaseGuard.run<Reservation>(() async {
      final Map<String, dynamic>? row = await _client
          .from('reservations')
          .select(_select)
          .eq('id', id)
          .maybeSingle();
      if (row == null) {
        throw const AppFailure('No se encontró la reserva.');
      }
      return ReservationMapper.toEntity(ReservationModel.fromJson(row));
    });
  }

  @override
  Future<String> reserve({required String eventId, required int quantity}) {
    return SupabaseGuard.run<String>(
      () => _client.rpc<String>(
        'reserve_event',
        params: <String, dynamic>{
          'p_event_id': eventId,
          'p_quantity': quantity,
        },
      ),
    );
  }

  @override
  Future<void> confirm(String reservationId) {
    return SupabaseGuard.run<void>(() async {
      await _client.rpc<String>(
        'confirm_reservation',
        params: <String, dynamic>{'p_reservation_id': reservationId},
      );
    });
  }

  @override
  Future<void> cancel(String reservationId) {
    return SupabaseGuard.run<void>(() async {
      await _client.rpc<String>(
        'cancel_reservation',
        params: <String, dynamic>{'p_reservation_id': reservationId},
      );
    });
  }
}
