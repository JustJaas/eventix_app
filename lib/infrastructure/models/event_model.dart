class EventModel {
  const EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.city,
    required this.venue,
    required this.startsAt,
    required this.price,
    required this.capacity,
    required this.availableSeats,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: (json['description'] as String?) ?? '',
      category: json['category'] as String,
      city: json['city'] as String,
      venue: json['venue'] as String,
      startsAt: json['starts_at'] as String,
      price: (json['price'] as num).toDouble(),
      capacity: json['capacity'] as int,
      availableSeats: json['available_seats'] as int,
    );
  }

  final String id;

  final String title;

  final String description;

  final String category;

  final String city;

  final String venue;

  final String startsAt;

  final double price;

  final int capacity;

  final int availableSeats;
}
