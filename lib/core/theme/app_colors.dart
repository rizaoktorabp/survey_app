import 'package:flutter/material.dart';

/// Extension on BuildContext untuk mengakses warna semantik yang
/// otomatis menyesuaikan Light / Dark mode.
extension AppColors on BuildContext {
  ColorScheme get _cs => Theme.of(this).colorScheme;

  // ── Mode helpers ─────────────────────────────────────────────────
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // ── Primary & Accent ─────────────────────────────────────────────
  Color get appPrimary            => _cs.primary;
  Color get appOnPrimary          => _cs.onPrimary;
  Color get appPrimaryContainer   => _cs.primaryContainer;
  Color get appAccent             => _cs.secondary;

  // ── Backgrounds & Surfaces ────────────────────────────────────────
  Color get appBackground => Theme.of(this).scaffoldBackgroundColor;
  Color get appSurface    => _cs.surface;
  Color get appCardColor  => Theme.of(this).cardColor;

  // ── Text ──────────────────────────────────────────────────────────
  Color get appTextPrimary   => _cs.onSurface;
  Color get appTextSecondary => _cs.onSurface.withValues(alpha: 0.6);
  Color get appTextHint      => _cs.onSurface.withValues(alpha: 0.38);

  // ── Status ────────────────────────────────────────────────────────
  Color get appError   => _cs.error;
  Color get appSuccess => isDark ? const Color(0xFF66BB6A) : const Color(0xFF2E7D32);

  // ── Divider & Border ──────────────────────────────────────────────
  Color get appDivider => _cs.outline.withValues(alpha: 0.3);
  Color get appBorder  => _cs.outline.withValues(alpha: 0.5);

  // ── Overlay ───────────────────────────────────────────────────────
  Color get appPrimaryOverlay => _cs.primary.withValues(alpha: 0.1);
  Color get appAccentOverlay  => _cs.secondary.withValues(alpha: 0.1);
}

// ─────────────────────────────────────────────────────────────────────────────
// Responsive Layout Extension
// Digunakan: context.isTablet, context.hPad, context.rGap, dll.
// ─────────────────────────────────────────────────────────────────────────────

extension AppResponsive on BuildContext {
  // ── Screen dimensions ─────────────────────────────────────────────
  double get screenWidth  => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Tablet = lebar ≥ 600 dp (termasuk iPad, phone landscape besar)
  bool get isTablet      => screenWidth >= 600;
  bool get isLargeTablet => screenWidth >= 900;

  /// iPhone SE lebar 375 dp — flag untuk layar ultra-kecil
  bool get isSmallPhone => screenWidth < 380;

  // ── Adaptive spacing ──────────────────────────────────────────────

  /// Horizontal padding utama: 12 (SE) → 16 (phone) → 24 (tablet)
  double get hPad {
    if (isTablet) return 24.0;
    if (isSmallPhone) return 12.0;
    return 16.0;
  }

  /// Vertical padding utama
  double get vPad => isTablet ? 24.0 : 16.0;

  /// Gap kecil antar elemen (tombol, field): 8 → 12 → 16
  double get rGap {
    if (isTablet) return 16.0;
    if (isSmallPhone) return 8.0;
    return 12.0;
  }

  /// Gap besar antar section: 20 → 24 → 32
  double get rGapLg {
    if (isTablet) return 32.0;
    if (isSmallPhone) return 20.0;
    return 24.0;
  }

  // ── Adaptive font sizes ───────────────────────────────────────────
  double get fontSm => isTablet ? 14.0 : 12.0;
  double get fontMd => isTablet ? 16.0 : 14.0;
  double get fontLg => isTablet ? 20.0 : 16.0;
  double get fontXl => isTablet ? 28.0 : 22.0;

  // ── Button height ─────────────────────────────────────────────────
  double get btnHeight => isTablet ? 56.0 : 50.0;
}

// ─────────────────────────────────────────────────────────────────────────────
// Responsive Utility Class
// Digunakan: Responsive.formMaxWidth(context), Responsive.padH(context)
// ─────────────────────────────────────────────────────────────────────────────

class Responsive {
  Responsive._();

  /// Lebar maksimal konten form di tablet (agar tidak membentang terlalu lebar)
  static double formMaxWidth(BuildContext ctx) =>
      ctx.isTablet ? 540.0 : double.infinity;

  /// EdgeInsets horizontal adaptif
  static EdgeInsets padH(BuildContext ctx) =>
      EdgeInsets.symmetric(horizontal: ctx.hPad);

  /// EdgeInsets semua sisi adaptif
  static EdgeInsets padAll(BuildContext ctx) => EdgeInsets.all(ctx.hPad);

  /// EdgeInsets horizontal + vertical adaptif
  static EdgeInsets padSymmetric(BuildContext ctx) =>
      EdgeInsets.symmetric(horizontal: ctx.hPad, vertical: ctx.vPad);
}
