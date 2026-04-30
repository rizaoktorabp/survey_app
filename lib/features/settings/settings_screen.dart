import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      // ValueListenableBuilder: rebuild hanya bagian body saat tema berubah
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: ThemeController.instance.themeMode,
        builder: (context, currentMode, _) {
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: Responsive.formMaxWidth(context)),
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: context.vPad),
                children: [
              // ── Seksi: Tampilan ────────────────────────────────────
              const _SectionHeader(label: 'Tampilan'),
              _ThemeSelectorCard(currentMode: currentMode),
            ],
          ),
        ),
      );
    },
  ),
);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section Header
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 6),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: context.appPrimary,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Theme Selector Card
// ─────────────────────────────────────────────────────────────────────────────

class _ThemeSelectorCard extends StatelessWidget {
  final ThemeMode currentMode;
  const _ThemeSelectorCard({required this.currentMode});

  @override
  Widget build(BuildContext context) {
    final ctrl = ThemeController.instance;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header row ──────────────────────────────────────────
            Row(
              children: [
                Icon(Icons.palette_outlined,
                    color: context.appPrimary, size: 22),
                const SizedBox(width: 10),
                Text(
                  'Tema Aplikasi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: context.appTextPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih tampilan yang nyaman untuk Anda',
              style:
                  TextStyle(fontSize: 12, color: context.appTextSecondary),
            ),
            const SizedBox(height: 16),

            // ── Tiga pilihan tema ────────────────────────────────────
            _ThemeOption(
              icon: Icons.light_mode_rounded,
              label: 'Light',
              subtitle: 'Tema terang',
              isSelected: currentMode == ThemeMode.light,
              onTap: () => ctrl.setThemeMode(ThemeMode.light),
            ),
            const SizedBox(height: 8),
            _ThemeOption(
              icon: Icons.dark_mode_rounded,
              label: 'Dark',
              subtitle: 'Tema gelap',
              isSelected: currentMode == ThemeMode.dark,
              onTap: () => ctrl.setThemeMode(ThemeMode.dark),
            ),
            const SizedBox(height: 8),
            _ThemeOption(
              icon: Icons.brightness_auto_rounded,
              label: 'Ikuti Sistem',
              subtitle: 'Menyesuaikan pengaturan perangkat',
              isSelected: currentMode == ThemeMode.system,
              onTap: () => ctrl.setThemeMode(ThemeMode.system),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Single theme option tile
// ─────────────────────────────────────────────────────────────────────────────

class _ThemeOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = context.appPrimary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isSelected
            ? primary.withValues(alpha: 0.08)
            : context.appSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? primary : context.appBorder,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        dense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        leading: Icon(icon,
            color: isSelected ? primary : context.appTextSecondary,
            size: 22),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected ? primary : context.appTextPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style:
              TextStyle(fontSize: 12, color: context.appTextSecondary),
        ),
        trailing: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: isSelected
              ? Icon(Icons.radio_button_checked_rounded,
                  key: const ValueKey(true),
                  color: primary,
                  size: 20)
              : Icon(Icons.radio_button_off_rounded,
                  key: const ValueKey(false),
                  color: context.appTextSecondary,
                  size: 20),
        ),
        onTap: onTap,
      ),
    );
  }
}
