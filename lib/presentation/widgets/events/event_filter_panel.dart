import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/format/app_formatters.dart';
import 'package:eventix/domain/entities/event_category.dart';
import 'package:eventix/domain/entities/event_filters.dart';
import 'package:eventix/presentation/helpers/category_icons.dart';
import 'package:eventix/presentation/providers/events/cities_provider.dart';
import 'package:eventix/presentation/providers/events/event_filters_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EventFilterPanel extends ConsumerWidget {
  const EventFilterPanel({super.key});

  Widget _scrollRow(List<Widget> chips) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          for (final Widget chip in chips) ...<Widget>[
            chip,
            const AppGap.horizontal(AppGapSize.sm),
          ],
        ],
      ),
    );
  }

  Future<void> _pickDate(
    BuildContext context,
    EventFilters filters,
    EventFiltersNotifier notifier,
  ) async {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: filters.date ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null) {
      notifier.setDate(picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final EventFilters filters = ref.watch(EventFiltersNotifier.provider);
    final EventFiltersNotifier notifier = ref.read(
      EventFiltersNotifier.provider.notifier,
    );
    final List<String> cities =
        ref.watch(CitiesProvider.provider).value ?? const <String>[];
    final DateTime? date = filters.date;

    return Padding(
      padding: AppLayout.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _scrollRow(<Widget>[
            AppChip(
              label: 'Todas las categorías',
              selected: filters.category == null,
              onSelected: (bool _) => notifier.setCategory(null),
            ),
            for (final EventCategory category in EventCategory.values)
              AppChip(
                label: category.label,
                icon: CategoryIcons.of(category),
                selected: filters.category == category,
                onSelected: (bool selected) =>
                    notifier.setCategory(selected ? category : null),
              ),
          ]),
          if (cities.isNotEmpty) ...<Widget>[
            const AppGap.vertical(AppGapSize.sm),
            _scrollRow(<Widget>[
              AppChip(
                label: 'Todas las ciudades',
                selected: filters.city == null,
                onSelected: (bool _) => notifier.setCity(null),
              ),
              for (final String city in cities)
                AppChip(
                  label: city,
                  icon: Icons.location_on_outlined,
                  selected: filters.city == city,
                  onSelected: (bool selected) =>
                      notifier.setCity(selected ? city : null),
                ),
            ]),
          ],
          const AppGap.vertical(AppGapSize.sm),
          Row(
            children: <Widget>[
              AppButton(
                label: date == null ? 'Elegir fecha' : AppFormatters.date(date),
                icon: Icons.calendar_today_outlined,
                variant: AppButtonVariant.outlined,
                size: AppButtonSize.small,
                onPressed: () => _pickDate(context, filters, notifier),
              ),
              if (date != null)
                AppIconButton(
                  icon: Icons.close,
                  tooltip: 'Quitar fecha',
                  onPressed: () => notifier.setDate(null),
                ),
              const Spacer(),
              if (filters.isActive)
                AppButton(
                  label: 'Limpiar filtros',
                  variant: AppButtonVariant.text,
                  size: AppButtonSize.small,
                  onPressed: notifier.clear,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
