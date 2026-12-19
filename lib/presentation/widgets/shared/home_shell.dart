import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onSelected,
        destinations: const <Widget>[
          NavigationDestination(
            icon: AppIcon(Icons.event_outlined),
            selectedIcon: AppIcon(Icons.event),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: AppIcon(Icons.confirmation_number_outlined),
            selectedIcon: AppIcon(Icons.confirmation_number),
            label: 'Mis reservas',
          ),
          NavigationDestination(
            icon: AppIcon(Icons.person_outline),
            selectedIcon: AppIcon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
