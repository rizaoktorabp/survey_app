import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Kontroler tema global tanpa state management package.
///
/// Menggunakan [ValueNotifier] bawaan Flutter.
/// Akses dari mana saja via [ThemeController.instance].
///
/// Contoh penggunaan di widget:
/// ```dart
/// ValueListenableBuilder<ThemeMode>(
///   valueListenable: ThemeController.instance.themeMode,
///   builder: (context, mode, _) { ... },
/// )
/// ```
class ThemeController {
  // ── Singleton ─────────────────────────────────────────────────────
  ThemeController._();
  static final ThemeController instance = ThemeController._();

  static const String _prefKey = 'app_theme_mode';

  // ── State (ValueNotifier — tanpa package apapun) ──────────────────
  final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  // ── Getters convenience ───────────────────────────────────────────
  bool get isLight  => themeMode.value == ThemeMode.light;
  bool get isDark   => themeMode.value == ThemeMode.dark;
  bool get isSystem => themeMode.value == ThemeMode.system;

  // ── Inisialisasi (dipanggil sekali di main) ───────────────────────

  /// Muat preferensi yang tersimpan dari SharedPreferences.
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    themeMode.value = _parse(prefs.getString(_prefKey));
  }

  // ── Public API ────────────────────────────────────────────────────

  /// Ubah tema dan simpan ke SharedPreferences secara real-time.
  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode; // trigger ValueListenableBuilder rebuild
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, _serialize(mode));
  }

  // ── Helpers ───────────────────────────────────────────────────────

  static ThemeMode _parse(String? v) => switch (v) {
        'light'  => ThemeMode.light,
        'dark'   => ThemeMode.dark,
        _        => ThemeMode.system,
      };

  static String _serialize(ThemeMode m) => switch (m) {
        ThemeMode.light  => 'light',
        ThemeMode.dark   => 'dark',
        ThemeMode.system => 'system',
      };
}
