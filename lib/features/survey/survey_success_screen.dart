import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Halaman konfirmasi setelah survei berhasil disimpan.
///
/// Parameter:
/// - [surveyId]  : ID integer dari record yang baru disimpan (dari `insert()`)
/// - [namaToko]  : Nama toko yang di-survei (ditampilkan sebagai subtitle)
/// - [onSurveyBaru] : Callback opsional saat user menekan "Survei Baru"
class SurveySuccessScreen extends StatefulWidget {
  final int surveyId;
  final String namaToko;
  final VoidCallback? onSurveyBaru;

  const SurveySuccessScreen({
    super.key,
    required this.surveyId,
    required this.namaToko,
    this.onSurveyBaru,
  });

  @override
  State<SurveySuccessScreen> createState() => _SurveySuccessScreenState();
}

class _SurveySuccessScreenState extends State<SurveySuccessScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);

    _scaleAnim = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
      ),
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    WidgetsBinding.instance.addPostFrameCallback((_) => _ctrl.forward());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // Format ID jadi nomor survei yang human-friendly
  String get _nomorSurvei {
    final year = DateTime.now().year;
    final seq = widget.surveyId.toString().padLeft(3, '0');
    return '#SRV-$year-$seq';
  }

  void _handleSurveyBaru() {
    if (widget.onSurveyBaru != null) {
      widget.onSurveyBaru!();
    } else {
      Navigator.pop(context, 'new');
    }
  }

  void _handleLihatRiwayat() {
    Navigator.pop(context, 'history');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appBackground,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    maxWidth: Responsive.formMaxWidth(context)),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.hPad,
                    vertical: 32,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ── Ilustrasi Sukses ─────────────────────────────
                      ScaleTransition(
                        scale: _scaleAnim,
                        child: const _SuccessIllustration(),
                      ),
                      SizedBox(height: context.isTablet ? 44 : 36),

                      // ── Pesan Utama ──────────────────────────────────
                      Text(
                        'Survei Berhasil Disimpan!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: context.isTablet ? 28 : 24,
                          fontWeight: FontWeight.bold,
                          color: context.appTextPrimary,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.namaToko,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: context.isTablet ? 20 : 18,
                          color: context.appTextSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Badge Nomor Survei ───────────────────────────
                      _SurveyNumberBadge(nomorSurvei: _nomorSurvei),

                      SizedBox(height: context.isTablet ? 52 : 44),

                      // ── Tombol Aksi ──────────────────────────────────
                      _ActionButtons(
                        onSurveyBaru: _handleSurveyBaru,
                        onLihatRiwayat: _handleLihatRiwayat,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget Ilustrasi Sukses
// ─────────────────────────────────────────────────────────────────────────────

class _SuccessIllustration extends StatelessWidget {
  const _SuccessIllustration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Lingkaran luar dekoratif — pakai semantic color
        Container(
          width: 170,
          height: 170,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.appSuccess.withValues(alpha: 0.08),
          ),
        ),
        // Lingkaran tengah — gradient hijau
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                context.appSuccess,
                context.appSuccess.withValues(alpha: 0.7),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: context.appSuccess.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.check_rounded,
            size: 64,
            color: Colors.white,
          ),
        ),
        // Badge clipboard di pojok kanan atas
        Positioned(
          top: 14,
          right: 14,
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: context.appPrimary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: context.appPrimary.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(
              Icons.assignment_turned_in,
              size: 18,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget Badge Nomor Survei
// ─────────────────────────────────────────────────────────────────────────────

class _SurveyNumberBadge extends StatelessWidget {
  final String nomorSurvei;
  const _SurveyNumberBadge({required this.nomorSurvei});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: context.appCardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.appPrimary.withValues(alpha: 0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.tag_rounded, size: 18, color: context.appPrimary),
          const SizedBox(width: 8),
          Text(
            'Nomor Survei',
            style: TextStyle(
              fontSize: 12,
              color: context.appTextSecondary,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 1,
            height: 16,
            color: context.appDivider,
          ),
          const SizedBox(width: 10),
          Text(
            nomorSurvei,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: context.appPrimary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget Tombol Aksi
// ─────────────────────────────────────────────────────────────────────────────

class _ActionButtons extends StatelessWidget {
  final VoidCallback onSurveyBaru;
  final VoidCallback onLihatRiwayat;

  const _ActionButtons({
    required this.onSurveyBaru,
    required this.onLihatRiwayat,
  });

  @override
  Widget build(BuildContext context) {
    final btnHeight = context.isTablet ? 56.0 : 52.0;
    final btnFontSize = context.isTablet ? 16.0 : 15.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Tombol Primer (Survei Baru) ──────────────────────────────
        SizedBox(
          height: btnHeight,
          child: ElevatedButton.icon(
            onPressed: onSurveyBaru,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
            ),
            icon: const Icon(Icons.add_circle_outline_rounded, size: 20),
            label: Text(
              'Survei Baru',
              style: TextStyle(
                  fontSize: btnFontSize, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        SizedBox(height: context.rGap),

        // ── Tombol Sekunder (Lihat Riwayat) ─────────────────────────
        SizedBox(
          height: btnHeight,
          child: OutlinedButton.icon(
            onPressed: onLihatRiwayat,
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.history_rounded, size: 20),
            label: Text(
              'Lihat Riwayat',
              style: TextStyle(
                  fontSize: btnFontSize, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
