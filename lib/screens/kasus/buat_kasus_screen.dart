import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';
import '../../providers/kasus_provider.dart';

class BuatKasusScreen extends StatefulWidget {
  const BuatKasusScreen({super.key});

  @override
  State<BuatKasusScreen> createState() => _BuatKasusScreenState();
}

class _BuatKasusScreenState extends State<BuatKasusScreen> {
  final _formKey = GlobalKey<FormState>();
  final _deskripsiCtrl = TextEditingController();
  final _lokasiCtrl = TextEditingController();
  String? _selectedJenis;
  DateTime _tanggalKejadian = DateTime.now();

  @override
  void dispose() {
    _deskripsiCtrl.dispose();
    _lokasiCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalKejadian,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _tanggalKejadian = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    Helpers.showLoadingDialog(context);
    final success = await context.read<KasusProvider>().createKasus(
          jenisKasus: _selectedJenis!,
          deskripsi: _deskripsiCtrl.text.trim(),
          petugasId: auth.user!.uid,
          namaPetugas: auth.user!.nama,
          lokasi: _lokasiCtrl.text.trim(),
          tanggalKejadian: _tanggalKejadian,
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    if (success) {
      Helpers.showSnackBar(context, 'Kasus berhasil dibuat');
      Navigator.of(context).pop();
    } else {
      Helpers.showSnackBar(context, 'Gagal membuat kasus', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Kasus Baru')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _selectedJenis,
                decoration: const InputDecoration(
                  labelText: AppStrings.jenisKejadian,
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: AppStrings.jenisKejadianList
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedJenis = v),
                validator: (v) => v == null ? 'Pilih jenis kasus' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Kasus',
                  alignLabelWithHint: true,
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? AppStrings.errorRequired
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _lokasiCtrl,
                decoration: const InputDecoration(
                  labelText: 'Lokasi Kejadian',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? AppStrings.errorRequired
                    : null,
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.calendar_today_outlined,
                      color: AppColors.primary, size: 20),
                ),
                title: const Text('Tanggal Kejadian'),
                subtitle: Text(Helpers.formatDate(_tanggalKejadian)),
                trailing: TextButton(
                  onPressed: _pilihTanggal,
                  child: const Text('Ubah'),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: AppColors.inputBorder),
                ),
                tileColor: Colors.white,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.folder_special_outlined),
                label: const Text('Buat Kasus'),
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
