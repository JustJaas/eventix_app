import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:eventix/domain/entities/event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class EventDetailProvider {
  EventDetailProvider._();

  static final FutureProviderFamily<Event, String> provider =
      FutureProvider.family<Event, String>(
        (Ref ref, String id) =>
            ref.watch(AppProviders.eventRepository).fetchEvent(id),
      );
}
