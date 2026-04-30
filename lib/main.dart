import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/auth/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id', null);

  // Muat preferensi tema sebelum app berjalan
  await ThemeController.instance.init();

  runApp(const SurveyProdukApp());
}

class SurveyProdukApp extends StatelessWidget {
  const SurveyProdukApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder adalah widget bawaan Flutter —
    // rebuild MaterialApp setiap kali ThemeController.themeMode berubah.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance.themeMode,
      builder: (context, currentMode, _) {
        return MaterialApp(
          title: 'Survey Produk',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
