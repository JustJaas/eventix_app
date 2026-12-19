import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/helpers/async_status.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/presentation/widgets/reservations/reservation_card.dart';
import 'package:eventix/presentation/providers/reservations/reservations_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MyReservationsScreen extends ConsumerWidget {
  const MyReservationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Reservation>> async = ref.watch(
      ReservationsNotifier.provider,
    );
    final List<Reservation> reservations = async.value ?? const <Reservation>[];
    final ReservationsNotifier notifier = ref.read(
      ReservationsNotifier.provider.notifier,
    );

    return AppListPage(
      title: 'Mis reservas',
      status: AsyncStatus.ofList<Reservation>(async),
      itemCount: reservations.length,
      itemBuilder: (BuildContext context, int index) {
        final Reservation reservation = reservations[index];
        return ReservationCard(
          reservation: reservation,
          onTap: () => context.go(AppRoutes.reservationPath(reservation.id)),
        );
      },
      onRefresh: notifier.refresh,
      loadingMessage: 'Cargando tus reservas...',
      emptyTitle: 'Aún no tienes reservas',
      emptyMessage: 'Explora los eventos y reserva tu primera entrada.',
      emptyIcon: Icons.confirmation_number_outlined,
      emptyActionLabel: 'Ver eventos',
      onEmptyAction: () => context.go(AppRoutes.events),
      errorMessage: AppFailure.messageOf(async.error),
      onRetry: notifier.refresh,
    );
  }
}
