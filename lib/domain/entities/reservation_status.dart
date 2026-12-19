enum ReservationStatus {
  pending('pending', 'Pendiente'),
  confirmed('confirmed', 'Confirmada'),
  cancelled('cancelled', 'Cancelada');

  const ReservationStatus(this.value, this.label);

  final String value;

  final String label;

  static ReservationStatus fromValue(String value) {
    return ReservationStatus.values.firstWhere(
      (ReservationStatus status) => status.value == value,
      orElse: () => ReservationStatus.pending,
    );
  }
}
