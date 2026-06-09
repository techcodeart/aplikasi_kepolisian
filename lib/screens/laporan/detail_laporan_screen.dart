import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';
import '../../models/laporan_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/laporan_provider.dart';

class DetailLaporanScreen extends StatelessWidget {
  final LaporanModel laporan;

  const DetailLaporanScreen({super.key, required this.laporan});

  @override
  Widget build(BuildContext context) {
    final isPolisi = context.read<AuthProvider>().isPolisi;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Laporan'),
        actions: [
          if (isPolisi)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _showUpdateStatusDialog(context),
              tooltip: 'Update Status',
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StatusHeader(laporan: laporan),
            const SizedBox(height: 16),
            _InfoCard(laporan: laporan),
            const SizedBox(height: 16),
            if (laporan.fotoUrls.isNotEmpty) ...[
              _FotoSection(urls: laporan.fotoUrls),
              const SizedBox(height: 16),
            ],
            _ProgressSection(laporan: laporan),
            if (laporan.catatan != null && laporan.catatan!.isNotEmpty) ...[
              const SizedBox(height: 16),
              _CatatanSection(catatan: laporan.catatan!),
            ],
          ],
        ),
      ),
    );
  }

  void _showUpdateStatusDialog(BuildContext context) {
    String? selectedStatus = laporan.status;
    final catatanCtrl = TextEditingController(text: laporan.catatan);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Update Status Laporan'),
        content: StatefulBuilder(
          builder: (ctx, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...['menunggu', 'diproses', 'selesai', 'ditolak'].map((s) {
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
                controller: catatanCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan (opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal')),
          ElevatedButton(
            onPressed: () async {
              final auth = context.read<AuthProvider>();
              await context.read<LaporanProvider>().updateStatus(
                    laporanId: laporan.id,
                    status: selectedStatus!,
                    petugasId: auth.user?.uid,
                    namaPetugas: auth.user?.nama,
                    catatan: catatanCtrl.text.trim(),
                  );
              catatanCtrl.dispose();
              if (context.mounted) {
                Navigator.pop(context);
                Helpers.showSnackBar(context, 'Status berhasil diupdate');
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _StatusHeader extends StatelessWidget {
  final LaporanModel laporan;
  const _StatusHeader({required this.laporan});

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
              const Icon(Icons.description_rounded,
                  color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  laporan.jenisKejadian,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Helpers.statusBadge(laporan.status),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.access_time, color: Colors.white70, size: 14),
              const SizedBox(width: 6),
              Text(
                Helpers.formatDateTime(laporan.tanggal),
                style:
                    const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  color: Colors.white70, size: 14),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  laporan.lokasi,
                  style:
                      const TextStyle(color: Colors.white70, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final LaporanModel laporan;
  const _InfoCard({required this.laporan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Informasi Pelapor',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _InfoRow(Icons.person_outline, 'Nama', laporan.namaPelapor),
            _InfoRow(Icons.phone_outlined, 'Telepon', laporan.phonePelapor),
            const Divider(height: 20),
            const Text('Deskripsi Kejadian',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text(
              laporan.deskripsi,
              style: const TextStyle(
                  color: AppColors.textSecondary, height: 1.5, fontSize: 14),
            ),
            if (laporan.namaPetugas != null) ...[
              const Divider(height: 20),
              _InfoRow(
                  Icons.local_police_outlined, 'Petugas', laporan.namaPetugas!),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textHint),
          const SizedBox(width: 8),
          Text('$label: ',
              style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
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

class _FotoSection extends StatelessWidget {
  final List<String> urls;
  const _FotoSection({required this.urls});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Foto Bukti',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: urls.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(urls[i],
                        width: 120, height: 120, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressSection extends StatelessWidget {
  final LaporanModel laporan;
  const _ProgressSection({required this.laporan});

  static const steps = [
    ('menunggu', 'Laporan Diterima', Icons.inbox_rounded),
    ('diproses', 'Sedang Diproses', Icons.sync_rounded),
    ('selesai', 'Selesai', Icons.check_circle_rounded),
  ];

  int get _currentStep {
    switch (laporan.status) {
      case 'menunggu':
        return 0;
      case 'diproses':
        return 1;
      case 'selesai':
        return 2;
      default:
        return -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (laporan.status == 'ditolak') {
      return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.cancel_outlined, color: AppColors.error),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Laporan ini telah ditolak',
                    style: TextStyle(
                        color: AppColors.error, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Progres Laporan',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            ...steps.asMap().entries.map((entry) {
              final i = entry.key;
              final (_, label, icon) = entry.value;
              final isDone = i <= _currentStep;
              final isCurrent = i == _currentStep;
              return Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isDone
                              ? AppColors.primary
                              : AppColors.background,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDone
                                ? AppColors.primary
                                : AppColors.divider,
                            width: 2,
                          ),
                        ),
                        child: Icon(icon,
                            color: isDone
                                ? Colors.white
                                : AppColors.textHint,
                            size: 18),
                      ),
                      if (i < steps.length - 1)
                        Container(
                          width: 2,
                          height: 24,
                          color: i < _currentStep
                              ? AppColors.primary
                              : AppColors.divider,
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isDone
                            ? AppColors.textPrimary
                            : AppColors.textHint,
                        fontWeight: isCurrent
                            ? FontWeight.w700
                            : FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _CatatanSection extends StatelessWidget {
  final String catatan;
  const _CatatanSection({required this.catatan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.comment_outlined,
                    size: 18, color: AppColors.primary),
                SizedBox(width: 8),
                Text('Catatan Petugas',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 10),
            Text(catatan,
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
