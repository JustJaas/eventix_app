import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/format/app_formatters.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/presentation/helpers/event_availability.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, required this.onTap});

  final Event event;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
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
                  event.title,
                  variant: AppTextVariant.titleMedium,
                  maxLines: 2,
                ),
              ),
              const AppGap.horizontal(AppGapSize.sm),
              AppBadge(
                label: AppFormatters.price(event.price),
                type: event.isFree ? AppStatusType.success : AppStatusType.info,
              ),
            ],
          ),
          const AppGap.vertical(AppGapSize.xs),
          AppText(
            AppFormatters.dateTime(event.startsAt),
            color: colorScheme.onSurfaceVariant,
          ),
          AppText(
            '${event.venue} · ${event.city}',
            color: colorScheme.onSurfaceVariant,
            maxLines: 1,
          ),
          const AppGap.vertical(AppGapSize.sm),
          Row(
            children: <Widget>[
              AppBadge(label: event.category.label),
              const Spacer(),
              AppBadge(
                label: EventAvailability.label(event),
                type: EventAvailability.type(event),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
