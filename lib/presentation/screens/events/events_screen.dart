import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/helpers/async_status.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:eventix/presentation/widgets/events/event_card.dart';
import 'package:eventix/presentation/widgets/events/event_filter_panel.dart';
import 'package:eventix/presentation/providers/events/event_filters_notifier.dart';
import 'package:eventix/presentation/providers/events/events_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Event>> async = ref.watch(EventsNotifier.provider);
    final EventFilters filters = ref.watch(EventFiltersNotifier.provider);
    final List<Event> events = async.value ?? const <Event>[];
    final EventsNotifier notifier = ref.read(EventsNotifier.provider.notifier);

    return AppListPage(
      title: 'Eventos',
      header: const EventFilterPanel(),
      status: AsyncStatus.ofList<Event>(async),
      itemCount: events.length,
      itemBuilder: (BuildContext context, int index) {
        final Event event = events[index];
        return EventCard(
          event: event,
          onTap: () => context.go(AppRoutes.eventPath(event.id)),
        );
      },
      onRefresh: notifier.refresh,
      loadingMessage: 'Buscando eventos...',
      emptyTitle: 'No hay eventos',
      emptyMessage: filters.isActive
          ? 'Ningún evento coincide con tus filtros. Prueba con otros.'
          : 'Aún no hay eventos publicados. Vuelve pronto.',
      emptyIcon: Icons.event_busy_outlined,
      emptyActionLabel: filters.isActive ? 'Limpiar filtros' : null,
      onEmptyAction: filters.isActive
          ? ref.read(EventFiltersNotifier.provider.notifier).clear
          : null,
      errorMessage: AppFailure.messageOf(async.error),
      onRetry: notifier.refresh,
    );
  }
}
