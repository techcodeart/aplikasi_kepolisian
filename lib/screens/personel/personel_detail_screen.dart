import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';
import '../../models/personel_model.dart';

class PersonelDetailScreen extends StatelessWidget {
  final PersonelModel personel;
  const PersonelDetailScreen({super.key, required this.personel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Personel')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _ProfileHeader(personel: personel),
            Padding(
              padding: const EdgeInsets.all(16),
              child: _InfoCard(personel: personel),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final PersonelModel personel;
  const _ProfileHeader({required this.personel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            backgroundImage: personel.photoUrl != null
                ? NetworkImage(personel.photoUrl!)
                : null,
            child: personel.photoUrl == null
                ? Text(
                    personel.nama.isNotEmpty
                        ? personel.nama[0].toUpperCase()
                        : 'P',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w700),
                  )
                : null,
          ),
          const SizedBox(height: 14),
          Text(
            personel.nama,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            personel.pangkat,
            style:
                TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 14),
          ),
          const SizedBox(height: 8),
          Helpers.statusBadge(personel.status),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final PersonelModel personel;
  const _InfoCard({required this.personel});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Informasi Kepegawaian',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _Row(Icons.numbers, 'NRP', personel.nrp),
            _Row(Icons.military_tech_outlined, 'Pangkat', personel.pangkat),
            _Row(Icons.work_outline, 'Jabatan', personel.jabatan),
            _Row(Icons.business_outlined, 'Satuan', personel.satuan),
            const Divider(height: 20),
            const Text('Kontak',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _Row(Icons.phone_outlined, 'Telepon', personel.phone),
            _Row(Icons.email_outlined, 'Email', personel.email),
            if (personel.tanggalMasuk != null) ...[
              const Divider(height: 20),
              _Row(Icons.calendar_today_outlined, 'Tgl. Masuk',
                  Helpers.formatDate(personel.tanggalMasuk!)),
            ],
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
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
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
