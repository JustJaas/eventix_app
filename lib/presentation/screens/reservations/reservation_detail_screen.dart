import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/core/format/app_formatters.dart';
import 'package:eventix/presentation/helpers/async_status.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/domain/entities/ticket.dart';
import 'package:eventix/presentation/providers/reservations/reservation_detail_provider.dart';
import 'package:eventix/presentation/helpers/reservation_status_style.dart';
import 'package:eventix/presentation/providers/reservations/reservations_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReservationDetailScreen extends ConsumerStatefulWidget {
  const ReservationDetailScreen({super.key, required this.reservationId});

  final String reservationId;

  @override
  ConsumerState<ReservationDetailScreen> createState() =>
      _ReservationDetailScreenState();
}

class _ReservationDetailScreenState
    extends ConsumerState<ReservationDetailScreen> {
  bool _isBusy = false;
  String? _errorMessage;

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });
    try {
      await action();
    } on AppFailure catch (error) {
      if (mounted) {
        setState(() => _errorMessage = error.message);
      }
    } finally {
      if (mounted) {
        setState(() => _isBusy = false);
      }
    }
  }

  Future<void> _confirm() {
    return _run(
      () => ref
          .read(ReservationsNotifier.provider.notifier)
          .confirm(widget.reservationId),
    );
  }

  Future<void> _cancel() async {
    final bool? accepted = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const AppText(
          '¿Cancelar la reserva?',
          variant: AppTextVariant.titleLarge,
        ),
        content: const AppText(
          'Se liberarán los cupos y tus entradas dejarán de ser válidas.',
        ),
        actions: <Widget>[
          AppButton(
            label: 'Volver',
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: 'Cancelar reserva',
            variant: AppButtonVariant.danger,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (accepted != true) {
      return;
    }
    await _run(
      () => ref
          .read(ReservationsNotifier.provider.notifier)
          .cancel(widget.reservationId),
    );
  }

  Widget _buildHeader(BuildContext context, Reservation reservation) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AppBadge(
          label: reservation.status.label,
          type: ReservationStatusStyle.badgeType(reservation.status),
        ),
        const AppGap.vertical(AppGapSize.sm),
        AppText(
          reservation.event.title,
          variant: AppTextVariant.headlineMedium,
        ),
        const AppGap.vertical(AppGapSize.xs),
        AppText(
          AppFormatters.dateTime(reservation.event.startsAt),
          color: colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }

  Widget _buildSummary(Reservation reservation) {
    final String unitPrice = AppFormatters.price(reservation.event.price);
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            AppText('${reservation.quantity} × $unitPrice'),
            AppText(
              AppFormatters.price(reservation.totalPrice),
              variant: AppTextVariant.titleMedium,
            ),
          ],
        ),
        const AppGap.vertical(AppGapSize.xs),
        Align(
          alignment: Alignment.centerLeft,
          child: AppText(
            '${reservation.event.venue}, ${reservation.event.city}',
            variant: AppTextVariant.bodySmall,
          ),
        ),
      ],
    );
  }

  Widget _buildTickets(Reservation reservation) {
    return Column(
      children: <Widget>[
        for (int i = 0; i < reservation.tickets.length; i++)
          AppListItem(
            title: 'Entrada ${i + 1}',
            subtitle: _ticketCode(reservation.tickets[i]),
            leading: const AppIcon(Icons.confirmation_number_outlined),
          ),
      ],
    );
  }

  String _ticketCode(Ticket ticket) => 'Código ${ticket.code}';

  Widget? _buildBanner(Reservation reservation) {
    final String? error = _errorMessage;
    if (error != null) {
      return AppBanner(
        message: error,
        type: AppStatusType.error,
        onClose: () => setState(() => _errorMessage = null),
      );
    }
    if (reservation.isPending) {
      return const AppBanner(
        title: 'Reserva pendiente',
        message:
            'Tus cupos están retenidos. Confirma el pago para recibir tus entradas.',
        type: AppStatusType.warning,
      );
    }
    if (reservation.isConfirmed) {
      return const AppBanner(
        title: 'Compra confirmada',
        message: 'Tus entradas están listas. ¡Disfruta el evento!',
        type: AppStatusType.success,
      );
    }
    return const AppBanner(
      message: 'Esta reserva fue cancelada y los cupos se liberaron.',
    );
  }

  Widget? _buildBottomAction(Reservation reservation) {
    if (reservation.isCancelled) {
      return null;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (reservation.isPending) ...<Widget>[
          AppButton(
            label: 'Pagar y confirmar (simulado)',
            icon: Icons.payment_outlined,
            size: AppButtonSize.large,
            isExpanded: true,
            isLoading: _isBusy,
            onPressed: _isBusy ? null : _confirm,
          ),
          const AppGap.vertical(AppGapSize.sm),
        ],
        AppButton(
          label: 'Cancelar reserva',
          variant: AppButtonVariant.outlined,
          color: Theme.of(context).colorScheme.error,
          isExpanded: true,
          onPressed: _isBusy ? null : _cancel,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<Reservation> async = ref.watch(
      ReservationDetailProvider.provider(widget.reservationId),
    );
    final Reservation? reservation = async.value;

    return AppDetailPage(
      title: 'Reserva',
      status: AsyncStatus.ofItem<Reservation>(async),
      header: reservation == null
          ? const SizedBox.shrink()
          : _buildHeader(context, reservation),
      sections: reservation == null
          ? const <Widget>[]
          : <Widget>[
              AppSection(title: 'Resumen', child: _buildSummary(reservation)),
              if (reservation.isConfirmed)
                AppSection(
                  title: 'Tus entradas',
                  child: _buildTickets(reservation),
                ),
            ],
      banner: reservation == null ? null : _buildBanner(reservation),
      bottomAction: reservation == null
          ? null
          : _buildBottomAction(reservation),
      loadingMessage: 'Cargando reserva...',
      errorMessage: AppFailure.messageOf(async.error),
      onRetry: () => ref.invalidate(
        ReservationDetailProvider.provider(widget.reservationId),
      ),
    );
  }
}
