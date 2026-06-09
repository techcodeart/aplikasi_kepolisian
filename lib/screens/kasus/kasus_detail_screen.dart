import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';
import '../../models/kasus_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/kasus_provider.dart';

class KasusDetailScreen extends StatelessWidget {
  final KasusModel kasus;
  const KasusDetailScreen({super.key, required this.kasus});

  static const _statusOptions = [
    'baru',
    'investigasi',
    'penangkapan',
    'sidang',
    'selesai',
  ];

  @override
  Widget build(BuildContext context) {
    final isPolisi = context.read<AuthProvider>().isPolisi;
    return Scaffold(
      appBar: AppBar(
        title: Text(kasus.nomorKasus),
        actions: [
          if (isPolisi)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _showUpdateDialog(context),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderCard(kasus: kasus),
            const SizedBox(height: 16),
            _DetailCard(kasus: kasus),
            if (kasus.keterangan != null &&
                kasus.keterangan!.isNotEmpty) ...[
              const SizedBox(height: 16),
              _KeteranganCard(keterangan: kasus.keterangan!),
            ],
          ],
        ),
      ),
    );
  }

  void _showUpdateDialog(BuildContext context) {
    String selectedStatus = kasus.status;
    final ctrl = TextEditingController(text: kasus.keterangan);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Update Status Kasus'),
        content: StatefulBuilder(
          builder: (ctx, setState) => SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ..._statusOptions.map((s) {
                  final isSelected = selectedStatus == s;
                  return ListTile(
                    dense: true,
                    onTap: () => setState(() => selectedStatus = s),
                    leading: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.inputBorder,
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primary,
                                ),
                              ),
                            )
                          : null,
                    ),
                    title: Text(Helpers.statusLabel(s),
                        style: TextStyle(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal)),
                  );
                }),
                const SizedBox(height: 8),
                TextField(
                  controller: ctrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Keterangan',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<KasusProvider>().updateStatus(
                    kasus.id,
                    selectedStatus,
                    ctrl.text.trim(),
                  );
              ctrl.dispose();
              if (context.mounted) {
                Navigator.pop(context);
                Helpers.showSnackBar(context, 'Status kasus diperbarui');
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final KasusModel kasus;
  const _HeaderCard({required this.kasus});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.folder_special_outlined,
                  color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  kasus.jenisKasus,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700),
                ),
              ),
              Helpers.statusBadge(kasus.status),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            kasus.deskripsi,
            style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 13,
                height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final KasusModel kasus;
  const _DetailCard({required this.kasus});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Detail Kasus',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _Row(Icons.numbers, 'No. Kasus', kasus.nomorKasus),
            _Row(Icons.person_outline, 'Petugas', kasus.namaPetugas),
            _Row(Icons.location_on_outlined, 'Lokasi', kasus.lokasi),
            _Row(Icons.event_outlined, 'Tgl. Kejadian',
                Helpers.formatDate(kasus.tanggalKejadian)),
            _Row(Icons.create_outlined, 'Dibuat',
                Helpers.formatDateTime(kasus.createdAt)),
            if (kasus.tanggalSelesai != null)
              _Row(Icons.check_circle_outline, 'Tgl. Selesai',
                  Helpers.formatDate(kasus.tanggalSelesai!)),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _Row(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textHint),
          const SizedBox(width: 8),
          SizedBox(
            width: 110,
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500)),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    color: AppColors.textPrimary, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _KeteranganCard extends StatelessWidget {
  final String keterangan;
  const _KeteranganCard({required this.keterangan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Keterangan',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 10),
            Text(keterangan,
                style: const TextStyle(
                    color: AppColors.textSecondary,
                    height: 1.5,
                    fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
