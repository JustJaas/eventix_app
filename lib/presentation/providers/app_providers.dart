import 'package:eventix/domain/datasources/auth_datasource.dart';
import 'package:eventix/domain/datasources/event_datasource.dart';
import 'package:eventix/domain/datasources/reservation_datasource.dart';
import 'package:eventix/domain/repositories/auth_repository.dart';
import 'package:eventix/domain/repositories/event_repository.dart';
import 'package:eventix/domain/repositories/reservation_repository.dart';
import 'package:eventix/infrastructure/datasources/supabase_auth_datasource.dart';
import 'package:eventix/infrastructure/datasources/supabase_event_datasource.dart';
import 'package:eventix/infrastructure/datasources/supabase_reservation_datasource.dart';
import 'package:eventix/infrastructure/repositories/auth_repository_impl.dart';
import 'package:eventix/infrastructure/repositories/event_repository_impl.dart';
import 'package:eventix/infrastructure/repositories/reservation_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show Supabase, SupabaseClient;

class AppProviders {
  AppProviders._();

  static final Provider<SupabaseClient> supabaseClient =
      Provider<SupabaseClient>((Ref ref) => Supabase.instance.client);

  static final Provider<AuthDatasource> authDatasource =
      Provider<AuthDatasource>(
        (Ref ref) => SupabaseAuthDatasource(ref.watch(supabaseClient)),
      );

  static final Provider<EventDatasource> eventDatasource =
      Provider<EventDatasource>(
        (Ref ref) => SupabaseEventDatasource(ref.watch(supabaseClient)),
      );

  static final Provider<ReservationDatasource> reservationDatasource =
      Provider<ReservationDatasource>(
        (Ref ref) => SupabaseReservationDatasource(ref.watch(supabaseClient)),
      );

  static final Provider<AuthRepository> authRepository =
      Provider<AuthRepository>(
        (Ref ref) => AuthRepositoryImpl(ref.watch(authDatasource)),
      );

  static final Provider<EventRepository> eventRepository =
      Provider<EventRepository>(
        (Ref ref) => EventRepositoryImpl(ref.watch(eventDatasource)),
      );

  static final Provider<ReservationRepository> reservationRepository =
      Provider<ReservationRepository>(
        (Ref ref) =>
            ReservationRepositoryImpl(ref.watch(reservationDatasource)),
      );
}
