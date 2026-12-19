import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/domain/entities/reservation_status.dart';

class ReservationStatusStyle {
  ReservationStatusStyle._();

  static AppStatusType badgeType(ReservationStatus status) {
    return switch (status) {
      ReservationStatus.pending => AppStatusType.warning,
      ReservationStatus.confirmed => AppStatusType.success,
      ReservationStatus.cancelled => AppStatusType.error,
    };
  }
}
