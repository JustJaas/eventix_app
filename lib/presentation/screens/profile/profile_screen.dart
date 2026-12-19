import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/domain/entities/app_user.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/providers/theme/theme_mode_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Widget _themeChip(
    WidgetRef ref,
    ThemeMode current,
    ThemeMode mode,
    String label,
    IconData icon,
  ) {
    return AppChip(
      label: label,
      icon: icon,
      selected: current == mode,
      onSelected: (bool _) =>
          ref.read(ThemeModeNotifier.provider.notifier).setMode(mode),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppUser? user = ref.watch(AuthNotifier.provider).user;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String name = user?.displayName ?? '';
    final ThemeMode themeMode = ref.watch(ThemeModeNotifier.provider);

    return AppDetailTemplate(
      title: 'Perfil',
      header: Row(
        children: <Widget>[
          AppAvatar(label: name, size: AppAvatarSize.large),
          const AppGap.horizontal(AppGapSize.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppText(name, variant: AppTextVariant.titleLarge, maxLines: 1),
                AppText(
                  user?.email ?? '',
                  color: colorScheme.onSurfaceVariant,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
      sections: <Widget>[
        AppSection(
          title: 'Apariencia',
          child: Row(
            children: <Widget>[
              _themeChip(
                ref,
                themeMode,
                ThemeMode.system,
                'Sistema',
                Icons.brightness_auto_outlined,
              ),
              const AppGap.horizontal(AppGapSize.sm),
              _themeChip(
                ref,
                themeMode,
                ThemeMode.light,
                'Claro',
                Icons.light_mode_outlined,
              ),
              const AppGap.horizontal(AppGapSize.sm),
              _themeChip(
                ref,
                themeMode,
                ThemeMode.dark,
                'Oscuro',
                Icons.dark_mode_outlined,
              ),
            ],
          ),
        ),
        AppSection(
          title: 'Cuenta',
          child: AppButton(
            label: 'Cerrar sesión',
            icon: Icons.logout,
            variant: AppButtonVariant.outlined,
            isExpanded: true,
            onPressed: () => ref.read(AuthNotifier.provider.notifier).signOut(),
          ),
        ),
      ],
    );
  }
}
