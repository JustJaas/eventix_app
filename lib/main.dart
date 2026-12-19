import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/config/app_env.dart';
import 'package:eventix/core/router/app_router.dart';
import 'package:eventix/presentation/providers/theme/theme_mode_notifier.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();
  if (!AppEnv.isConfigured) {
    throw StateError(
      'Faltan SUPABASE_URL o SUPABASE_ANON_KEY en el archivo .env',
    );
  }
  await Supabase.initialize(
    url: AppEnv.supabaseUrl,
    publishableKey: AppEnv.supabaseAnonKey,
  );
  runApp(
    ProviderScope(
      retry: (int retryCount, Object error) => null,
      child: const EventixApp(),
    ),
  );
}

class EventixApp extends ConsumerWidget {
  const EventixApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Eventix',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      themeMode: ref.watch(ThemeModeNotifier.provider),
      darkTheme: AppTheme.dark(),
      routerConfig: ref.watch(AppRouter.provider),
    );
  }
}
