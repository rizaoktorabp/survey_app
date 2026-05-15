import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/store_model.dart';

class NewSurveyScreen extends StatefulWidget {
  final StoreModel store;
  
  const NewSurveyScreen({super.key, required this.store});

  @override
  State<NewSurveyScreen> createState() => _NewSurveyScreenState();
}

class _NewSurveyScreenState extends State<NewSurveyScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _jumlahStokController = TextEditingController();
  final _catatanController = TextEditingController();
  
  File? _foto;
  bool _stokTersedia = true;
  bool _isSaving = false;

  @override
  void dispose() {
    _jumlahStokController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _ambilFoto() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    
    if (pickedFile != null) {
      setState(() {
        _foto = File(pickedFile.path);
      });
    }
  }

  void _simpan() async {
    // Menutup keyboard agar SnackBar tidak tertutup
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      if (_foto == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.warning),
                SizedBox(width: 8),
                Text('Foto Bukti wajib diambil'),
              ],
            ),
            backgroundColor: AppTheme.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }
      
      setState(() => _isSaving = true);
      
      // Simulasi proses menyimpan
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (!mounted) return;
      setState(() => _isSaving = false);
      
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data survei berhasil disimpan!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      
      // Opsional: pop kembali ke detail toko setelah berhasil
      // Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tambah Survei'),
            Text(widget.store.namaToko,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: Responsive.formMaxWidth(context)),
          child: SingleChildScrollView(
            padding: Responsive.padSymmetric(context),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Info Toko (readonly) ────────────────────
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.appPrimaryContainer.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.store.namaToko,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: context.appTextPrimary)),
                        Text(widget.store.alamat,
                            style: TextStyle(
                                color: context.appTextSecondary, fontSize: 12)),
                        Text('Stok awal: ${widget.store.jumlahTerima} pcs',
                            style: TextStyle(
                                color: context.appTextSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // ── Stok Tersedia (Switch) ──────────────────
                  Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.grey.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                    child: SwitchListTile(
                      title: const Text('Stok Tersedia', style: TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(_stokTersedia ? 'Barang tersedia di toko' : 'Barang habis/kosong', style: const TextStyle(fontSize: 12)),
                      value: _stokTersedia,
                      activeColor: context.appPrimary,
                      onChanged: (value) {
                        setState(() {
                          _stokTersedia = value;
                          if (!value) {
                            _jumlahStokController.text = '0';
                          }
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // ── Data Survei ───────────────────────────
                  TextFormField(
                    controller: _jumlahStokController,
                    decoration: const InputDecoration(
                      labelText: 'Jumlah Stok Saat Ini',
                      suffixText: 'pcs',
                      prefixIcon: Icon(Icons.inventory_2_outlined),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    enabled: _stokTersedia,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Wajib diisi';
                      if (int.tryParse(v) == null) return 'Harus berupa angka';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  TextFormField(
                    controller: _catatanController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (opsional)',
                      hintText: 'Kondisi barang, keterangan lainnya...',
                      prefixIcon: Icon(Icons.notes),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // ── Foto Bukti (WAJIB) ────────────────────
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _foto == null
                            ? AppTheme.error.withValues(alpha: 0.5)
                            : Colors.green,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.camera_alt, color: context.appPrimary),
                            const SizedBox(width: 8),
                            Text('Foto Bukti',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: context.appTextPrimary)),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: context.appError.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text('WAJIB',
                                  style: TextStyle(
                                      color: context.appError,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (_foto != null) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              _foto!,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.camera_alt_outlined),
                            label: Text(_foto != null
                                ? 'Ambil Ulang Foto'
                                : 'Ambil Foto Bukti'),
                            onPressed: _ambilFoto,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  
                  // ── Simpan ────────────────────────────────
                  SizedBox(
                    height: context.btnHeight - 2,
                    child: ElevatedButton.icon(
                      onPressed: _isSaving ? null : _simpan,
                      icon: _isSaving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.save),
                      label: Text(
                        _isSaving ? 'Menyimpan...' : 'SIMPAN SURVEI',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                    ),
                  ),
                  SizedBox(height: context.vPad),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
