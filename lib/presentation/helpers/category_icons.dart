import 'package:eventix/domain/entities/event_category.dart';
import 'package:flutter/material.dart';

class CategoryIcons {
  CategoryIcons._();

  static IconData of(EventCategory category) {
    return switch (category) {
      EventCategory.music => Icons.music_note_outlined,
      EventCategory.tech => Icons.computer_outlined,
      EventCategory.sports => Icons.sports_soccer_outlined,
      EventCategory.art => Icons.palette_outlined,
      EventCategory.food => Icons.restaurant_outlined,
    };
  }
}
