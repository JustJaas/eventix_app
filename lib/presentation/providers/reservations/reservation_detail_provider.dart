import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class ReservationDetailProvider {
  ReservationDetailProvider._();

  static final FutureProviderFamily<Reservation, String> provider =
      FutureProvider.family<Reservation, String>((Ref ref, String id) {
        ref.watch(
          AuthNotifier.provider.select((AuthViewState s) => s.user?.id),
        );
        return ref.watch(AppProviders.reservationRepository).fetchById(id);
      });
}
