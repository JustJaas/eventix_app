import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:eventix/presentation/providers/events/event_detail_provider.dart';
import 'package:eventix/presentation/providers/events/events_notifier.dart';
import 'package:eventix/presentation/providers/reservations/reservation_detail_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReservationsNotifier extends AsyncNotifier<List<Reservation>> {
  static final AsyncNotifierProvider<ReservationsNotifier, List<Reservation>>
  provider = AsyncNotifierProvider<ReservationsNotifier, List<Reservation>>(
    ReservationsNotifier.new,
  );

  @override
  Future<List<Reservation>> build() {
    // Si cambia el usuario, la lista se descarta y se vuelve a consultar.
    ref.watch(AuthNotifier.provider.select((AuthViewState s) => s.user?.id));
    return ref.watch(AppProviders.reservationRepository).fetchMine();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // El error queda reflejado en el estado y la pantalla lo muestra.
    }
  }

  Future<String> reserve({
    required String eventId,
    required int quantity,
  }) async {
    final String id = await ref
        .read(AppProviders.reservationRepository)
        .reserve(eventId: eventId, quantity: quantity);
    _invalidateRelated();
    return id;
  }

  Future<void> confirm(String reservationId) async {
    await ref.read(AppProviders.reservationRepository).confirm(reservationId);
    _invalidateRelated();
  }

  Future<void> cancel(String reservationId) async {
    await ref.read(AppProviders.reservationRepository).cancel(reservationId);
    _invalidateRelated();
  }

  void _invalidateRelated() {
    ref.invalidateSelf();
    ref.invalidate(EventsNotifier.provider);
    ref.invalidate(EventDetailProvider.provider);
    ref.invalidate(ReservationDetailProvider.provider);
  }
}
