import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/format/app_formatters.dart';
import 'package:eventix/domain/entities/reservation.dart';
import 'package:eventix/presentation/helpers/reservation_status_style.dart';
import 'package:flutter/material.dart';

class ReservationCard extends StatelessWidget {
  const ReservationCard({
    super.key,
    required this.reservation,
    required this.onTap,
  });

  final Reservation reservation;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String unit = reservation.quantity == 1 ? 'entrada' : 'entradas';
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: AppText(
                  reservation.event.title,
                  variant: AppTextVariant.titleMedium,
                  maxLines: 2,
                ),
              ),
              const AppGap.horizontal(AppGapSize.sm),
              AppBadge(
                label: reservation.status.label,
                type: ReservationStatusStyle.badgeType(reservation.status),
              ),
            ],
          ),
          const AppGap.vertical(AppGapSize.xs),
          AppText(
            AppFormatters.dateTime(reservation.event.startsAt),
            color: colorScheme.onSurfaceVariant,
          ),
          AppText(
            '${reservation.quantity} $unit · '
            '${AppFormatters.price(reservation.totalPrice)}',
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
