import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';
import '../../providers/laporan_provider.dart';

class BuatLaporanScreen extends StatefulWidget {
  const BuatLaporanScreen({super.key});

  @override
  State<BuatLaporanScreen> createState() => _BuatLaporanScreenState();
}

class _BuatLaporanScreenState extends State<BuatLaporanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _deskripsiCtrl = TextEditingController();
  final _lokasiCtrl = TextEditingController();
  String? _selectedJenis;
  List<File> _fotoFiles = [];
  double? _lat;
  double? _lng;
  bool _loadingLokasi = false;

  @override
  void dispose() {
    _deskripsiCtrl.dispose();
    _lokasiCtrl.dispose();
    super.dispose();
  }

  Future<void> _ambilFoto() async {
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage(imageQuality: 70, limit: 3);
    if (picked.isNotEmpty) {
      setState(() => _fotoFiles = picked.map((x) => File(x.path)).toList());
    }
  }

  Future<void> _dapatkanLokasi() async {
    setState(() => _loadingLokasi = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!mounted) return;
        Helpers.showSnackBar(context, 'Layanan lokasi tidak aktif',
            isError: true);
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      setState(() {
        _lat = pos.latitude;
        _lng = pos.longitude;
        _lokasiCtrl.text =
            'Lat: ${pos.latitude.toStringAsFixed(6)}, Lng: ${pos.longitude.toStringAsFixed(6)}';
      });
    } catch (e) {
      if (mounted) {
        Helpers.showSnackBar(context, 'Gagal mendapatkan lokasi', isError: true);
      }
    } finally {
      if (mounted) setState(() => _loadingLokasi = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final laporanProv = context.read<LaporanProvider>();

    Helpers.showLoadingDialog(context);
    final success = await laporanProv.submitLaporan(
      userId: auth.user!.uid,
      namaPelapor: auth.user!.nama,
      phonePelapor: auth.user!.phone,
      jenisKejadian: _selectedJenis!,
      deskripsi: _deskripsiCtrl.text.trim(),
      lokasi: _lokasiCtrl.text.trim(),
      lat: _lat,
      lng: _lng,
      fotoFiles: _fotoFiles.isNotEmpty ? _fotoFiles : null,
    );

    if (!mounted) return;
    Navigator.of(context).pop();
    if (success) {
      Helpers.showSnackBar(context, AppStrings.successLaporan);
      Navigator.of(context).pop();
    } else {
      Helpers.showSnackBar(context, laporanProv.error ?? 'Gagal kirim laporan',
          isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<LaporanProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.buatLaporan)),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInfoBanner(),
              const SizedBox(height: 16),
              _buildSectionTitle('Jenis & Deskripsi Kejadian'),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedJenis,
                decoration: const InputDecoration(
                  labelText: AppStrings.jenisKejadian,
                  prefixIcon:
                      Icon(Icons.category_outlined, color: AppColors.primary),
                ),
                items: AppStrings.jenisKejadianList
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedJenis = v),
                validator: (v) =>
                    v == null ? 'Pilih jenis kejadian' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiCtrl,
                maxLines: 4,
                maxLength: 500,
                decoration: const InputDecoration(
                  labelText: AppStrings.deskripsi,
                  alignLabelWithHint: true,
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 56),
                    child: Icon(Icons.notes_rounded, color: AppColors.primary),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return AppStrings.errorRequired;
                  }
                  if (v.trim().length < 20) {
                    return 'Deskripsi minimal 20 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 4),
              _buildSectionTitle('Lokasi Kejadian'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _lokasiCtrl,
                      decoration: const InputDecoration(
                        labelText: AppStrings.lokasi,
                        prefixIcon: Icon(Icons.location_on_outlined,
                            color: AppColors.primary),
                        hintText: 'Masukkan alamat atau gunakan GPS',
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? AppStrings.errorRequired
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: _loadingLokasi ? null : _dapatkanLokasi,
                      icon: _loadingLokasi
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: AppColors.primary))
                          : const Icon(Icons.my_location_rounded,
                              color: AppColors.primary),
                      tooltip: 'Gunakan lokasi saat ini',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSectionTitle('Foto Bukti (Opsional)'),
              const SizedBox(height: 12),
              _buildFotoSection(),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: isLoading ? null : _submit,
                icon: const Icon(Icons.send_rounded),
                label: const Text(AppStrings.kirimLaporan),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline_rounded, color: AppColors.primary, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Laporan akan diproses oleh petugas berwenang. Harap berikan informasi yang akurat.',
              style: TextStyle(fontSize: 12, color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildFotoSection() {
    return Column(
      children: [
        if (_fotoFiles.isNotEmpty)
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _fotoFiles.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(_fotoFiles[i],
                          width: 100, height: 100, fit: BoxFit.cover),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => setState(
                            () => _fotoFiles.removeAt(i)),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close,
                              color: Colors.white, size: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (_fotoFiles.isNotEmpty) const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _fotoFiles.length >= 3 ? null : _ambilFoto,
          icon: const Icon(Icons.add_photo_alternate_outlined),
          label: Text(_fotoFiles.isEmpty
              ? 'Tambah Foto (Maks. 3)'
              : 'Tambah Foto (${_fotoFiles.length}/3)'),
        ),
      ],
    );
  }
}
