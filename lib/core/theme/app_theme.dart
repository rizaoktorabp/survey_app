import 'package:flutter/material.dart';

class AppTheme {
  // ── Brand Colors (theme-independent) ─────────────────────────────
  static const Color primary       = Color(0xFF1565C0); // Biru tua
  static const Color primaryLight  = Color(0xFF90CAF9); // Biru muda (untuk dark)
  static const Color accent        = Color(0xFF00BFA5); // Teal
  static const Color accentLight   = Color(0xFF4DD0C4); // Teal muda (untuk dark)

  // ── Legacy static colors ─────────────────────────────────────────
  // CATATAN: Gunakan context.appTextPrimary / context.appTextSecondary
  // (dari app_colors.dart) di widget baru agar mendukung dark mode.
  static const Color background    = Color(0xFFF5F7FA);
  static const Color surface       = Colors.white;
  static const Color error         = Color(0xFFD32F2F);
  static const Color textPrimary   = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color divider       = Color(0xFFE5E7EB);

  // ── Network status colors ─────────────────────────────────────────
  static const Color networkWifi    = Color(0xFF2E7D32);
  static const Color networkMobile  = Color(0xFF1565C0);
  static const Color networkOffline = Color(0xFFD32F2F);

  // ── Public theme getters ──────────────────────────────────────────
  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme  => _buildTheme(Brightness.dark);

  // ── Internal builder ──────────────────────────────────────────────
  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark
        ? ColorScheme.fromSeed(
            seedColor: primary,
            brightness: Brightness.dark,
            primary: primaryLight,
            onPrimary: const Color(0xFF003258),
            secondary: accentLight,
            onSecondary: const Color(0xFF003734),
            surface: const Color(0xFF1E1E2E),
            onSurface: const Color(0xFFE2E8F0),
            error: const Color(0xFFCF6679),
            outline: const Color(0xFF4A4A6A),
          )
        : ColorScheme.fromSeed(
            seedColor: primary,
            primary: primary,
            secondary: accent,
            surface: Colors.white,
            error: error,
            outline: const Color(0xFFD1D5DB),
          );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isDark ? const Color(0xFF12121F) : const Color(0xFFF5F7FA),

      // ── Typography ──────────────────────────────────────────────
      textTheme: TextTheme(
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF1A1A2E)),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: isDark ? Colors.white : const Color(0xFF1A1A2E)),
        bodyLarge: TextStyle(fontSize: 16, color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1A1A2E)),
        bodyMedium: TextStyle(fontSize: 14, color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1A1A2E)),
        bodySmall: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF9CA3AF) : textSecondary),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF1A1A2E)),
      ),

      // ── AppBar ──────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? const Color(0xFF1A1A2E) : primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),

      // ── ElevatedButton ────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? primaryLight : primary,
          foregroundColor: isDark ? const Color(0xFF003258) : Colors.white,
          disabledBackgroundColor: isDark ? const Color(0xFF3A3A5C) : const Color(0xFFE5E7EB),
          disabledForegroundColor: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF9CA3AF),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Standardized to 12
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // ── OutlinedButton ────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? primaryLight : primary,
          disabledForegroundColor: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF9CA3AF),
          side: BorderSide(
            color: isDark ? primaryLight : primary,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Standardized to 12
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // ── Input ─────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF252535) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Standardized to 12
          borderSide: BorderSide(
              color: isDark
                  ? const Color(0xFF3A3A5C)
                  : const Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Standardized to 12
          borderSide: BorderSide(
              color: isDark
                  ? const Color(0xFF3A3A5C)
                  : const Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Standardized to 12
          borderSide: BorderSide(
            color: isDark ? primaryLight : primary,
            width: 2,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle:
            TextStyle(color: isDark ? const Color(0xFF9CA3AF) : textSecondary),
      ),

      // ── Card ──────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: isDark ? const Color(0xFF1E1E2E) : Colors.white,
        elevation: isDark ? 4 : 2,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),

      // ── FAB ───────────────────────────────────────────────────────
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: isDark ? primaryLight : primary,
        foregroundColor: isDark ? const Color(0xFF003258) : Colors.white,
      ),

      // ── SnackBar ──────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      // ── Divider ───────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: isDark ? const Color(0xFF2D2D45) : const Color(0xFFE5E7EB),
      ),

      // ── ListTile ──────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        iconColor: isDark ? primaryLight : primary,
        tileColor: Colors.transparent,
      ),

      // ── Switch ────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? primaryLight : primary;
          }
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return (isDark ? primaryLight : primary).withValues(alpha: 0.4);
          }
          return null;
        }),
      ),
    );
  }
}
