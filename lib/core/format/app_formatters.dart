class AppFormatters {
  AppFormatters._();

  static const List<String> _weekdays = <String>[
    'lun',
    'mar',
    'mié',
    'jue',
    'vie',
    'sáb',
    'dom',
  ];

  static const List<String> _months = <String>[
    'ene',
    'feb',
    'mar',
    'abr',
    'may',
    'jun',
    'jul',
    'ago',
    'sep',
    'oct',
    'nov',
    'dic',
  ];

  /// Fecha y hora: `sáb 20 dic · 19:30`.
  static String dateTime(DateTime value) {
    final String day = '${_weekdays[value.weekday - 1]} ${value.day}';
    final String month = _months[value.month - 1];
    return '$day $month · ${_two(value.hour)}:${_two(value.minute)}';
  }

  /// Solo fecha: `20 dic 2026`.
  static String date(DateTime value) {
    return '${value.day} ${_months[value.month - 1]} ${value.year}';
  }

  /// Precio: `Gratis` si es cero, o `$25.00`.
  static String price(double value) {
    if (value == 0) {
      return 'Gratis';
    }
    return '\$${value.toStringAsFixed(2)}';
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
}
