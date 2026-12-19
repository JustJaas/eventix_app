import 'package:eventix/domain/entities/event.dart';
import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/infrastructure/models/event_model.dart';

class EventMapper {
  EventMapper._();

  static Event toEntity(EventModel model) {
    return Event(
      id: model.id,
      title: model.title,
      description: model.description,
      category: EventCategory.fromValue(model.category),
      city: model.city,
      venue: model.venue,
      startsAt: DateTime.parse(model.startsAt).toLocal(),
      price: model.price,
      capacity: model.capacity,
      availableSeats: model.availableSeats,
    );
  }
}
