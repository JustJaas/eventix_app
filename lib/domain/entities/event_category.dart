enum EventCategory {
  music('music', 'Música'),
  tech('tech', 'Tecnología'),
  sports('sports', 'Deportes'),
  art('art', 'Arte'),
  food('food', 'Gastronomía');

  const EventCategory(this.value, this.label);

  final String value;

  final String label;

  static EventCategory fromValue(String value) {
    return EventCategory.values.firstWhere(
      (EventCategory category) => category.value == value,
      orElse: () => EventCategory.art,
    );
  }
}
