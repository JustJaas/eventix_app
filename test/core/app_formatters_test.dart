import 'package:eventix/core/format/app_formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('price muestra Gratis cuando vale cero', () {
    expect(AppFormatters.price(0), 'Gratis');
  });

  test('price formatea con dos decimales', () {
    expect(AppFormatters.price(25), '\$25.00');
  });

  test('dateTime incluye día, mes y hora', () {
    final DateTime value = DateTime(2026, 12, 19, 9, 5); // sábado
    expect(AppFormatters.dateTime(value), 'sáb 19 dic · 09:05');
  });

  test('date incluye el año', () {
    expect(AppFormatters.date(DateTime(2026, 1, 3)), '3 ene 2026');
  });
}
