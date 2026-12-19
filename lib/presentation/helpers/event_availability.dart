import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/domain/entities/event.dart';

class EventAvailability {
  EventAvailability._();

  static const int lowSeatsThreshold = 10;

  static String label(Event event) {
    if (event.hasStarted) {
      return 'Finalizado';
    }
    if (event.isSoldOut) {
      return 'Agotado';
    }
    final String unit = event.availableSeats == 1 ? 'cupo' : 'cupos';
    return '${event.availableSeats} $unit';
  }

  static AppStatusType type(Event event) {
    if (event.hasStarted || event.isSoldOut) {
      return AppStatusType.error;
    }
    if (event.availableSeats <= lowSeatsThreshold) {
      return AppStatusType.warning;
    }
    return AppStatusType.success;
  }
}
