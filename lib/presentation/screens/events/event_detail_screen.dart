import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/core/format/app_formatters.dart';
import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/helpers/async_status.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/rules/reservation_rules.dart';
import 'package:eventix/presentation/helpers/event_availability.dart';
import 'package:eventix/presentation/providers/events/event_detail_provider.dart';
import 'package:eventix/presentation/providers/reservations/reservations_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EventDetailScreen extends ConsumerStatefulWidget {
  const EventDetailScreen({super.key, required this.eventId});

  final String eventId;

  @override
  ConsumerState<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends ConsumerState<EventDetailScreen> {
  int _quantity = 1;
  bool _isReserving = false;
  String? _errorMessage;

  Future<void> _reserve(Event event, int quantity) async {
    setState(() {
      _isReserving = true;
      _errorMessage = null;
    });
    try {
      final String reservationId = await ref
          .read(ReservationsNotifier.provider.notifier)
          .reserve(eventId: event.id, quantity: quantity);
      if (!mounted) {
        return;
      }
      context.go(AppRoutes.reservationPath(reservationId));
    } on AppFailure catch (error) {
      if (mounted) {
        setState(() => _errorMessage = error.message);
      }
    } finally {
      if (mounted) {
        setState(() => _isReserving = false);
      }
    }
  }

  Widget _buildHeader(BuildContext context, Event event) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            AppBadge(label: event.category.label),
            const AppGap.horizontal(AppGapSize.sm),
            AppBadge(
              label: EventAvailability.label(event),
              type: EventAvailability.type(event),
            ),
          ],
        ),
        const AppGap.vertical(AppGapSize.sm),
        AppText(event.title, variant: AppTextVariant.headlineMedium),
        const AppGap.vertical(AppGapSize.xs),
        AppText(
          AppFormatters.dateTime(event.startsAt),
          color: colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }

  Widget _buildTickets(Event event, int quantity, int maxQuantity) {
    final bool canReserve = ReservationRules.canReserve(event);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const AppText('Precio por entrada'),
            AppText(
              AppFormatters.price(event.price),
              variant: AppTextVariant.titleMedium,
            ),
          ],
        ),
        if (canReserve) ...<Widget>[
          const AppGap.vertical(AppGapSize.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const AppText('Cantidad'),
              Row(
                children: <Widget>[
                  AppIconButton(
                    icon: Icons.remove_circle_outline,
                    tooltip: 'Quitar una entrada',
                    onPressed: quantity > 1
                        ? () => setState(() => _quantity = quantity - 1)
                        : null,
                  ),
                  AppText('$quantity', variant: AppTextVariant.titleMedium),
                  AppIconButton(
                    icon: Icons.add_circle_outline,
                    tooltip: 'Agregar una entrada',
                    onPressed: quantity < maxQuantity
                        ? () => setState(() => _quantity = quantity + 1)
                        : null,
                  ),
                ],
              ),
            ],
          ),
          AppText(
            'Máximo ${ReservationRules.maxTicketsPerReservation} por reserva.',
            variant: AppTextVariant.bodySmall,
          ),
        ],
      ],
    );
  }

  Widget? _buildBottomAction(Event event, int quantity) {
    if (ReservationRules.canReserve(event)) {
      final String total = AppFormatters.price(event.price * quantity);
      return AppButton(
        label: 'Reservar $quantity · $total',
        icon: Icons.confirmation_number_outlined,
        size: AppButtonSize.large,
        isExpanded: true,
        isLoading: _isReserving,
        onPressed: _isReserving ? null : () => _reserve(event, quantity),
      );
    }
    return AppButton(
      label: event.hasStarted ? 'Evento finalizado' : 'Agotado',
      size: AppButtonSize.large,
      isExpanded: true,
      onPressed: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<Event> async = ref.watch(
      EventDetailProvider.provider(widget.eventId),
    );
    final Event? event = async.value;
    final String? error = _errorMessage;

    int quantity = _quantity;
    int maxQuantity = 1;
    if (event != null) {
      maxQuantity = ReservationRules.maxFor(event);
      if (maxQuantity > 0 && quantity > maxQuantity) {
        quantity = maxQuantity;
      }
    }

    return AppDetailPage(
      title: 'Detalle del evento',
      status: AsyncStatus.ofItem<Event>(async),
      header: event == null
          ? const SizedBox.shrink()
          : _buildHeader(context, event),
      sections: event == null
          ? const <Widget>[]
          : <Widget>[
              AppSection(
                title: 'Descripción',
                child: AppText(
                  event.description.isEmpty
                      ? 'Este evento aún no tiene descripción.'
                      : event.description,
                ),
              ),
              AppSection(
                title: 'Lugar',
                child: AppText('${event.venue}, ${event.city}'),
              ),
              AppSection(
                title: 'Entradas',
                child: _buildTickets(event, quantity, maxQuantity),
              ),
            ],
      banner: error == null
          ? null
          : AppBanner(
              message: error,
              type: AppStatusType.error,
              onClose: () => setState(() => _errorMessage = null),
            ),
      bottomAction: event == null ? null : _buildBottomAction(event, quantity),
      loadingMessage: 'Cargando evento...',
      errorMessage: AppFailure.messageOf(async.error),
      onRetry: () =>
          ref.invalidate(EventDetailProvider.provider(widget.eventId)),
    );
  }
}
