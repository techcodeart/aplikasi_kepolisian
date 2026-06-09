import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../auth/login_screen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    if (user == null) return const SizedBox();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _ProfileHeader(user: user),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _InfoCard(user: user),
                  const SizedBox(height: 16),
                  _MenuCard(context: context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserModel user;
  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            backgroundImage:
                user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
            child: user.photoUrl == null
                ? Text(
                    user.nama.isNotEmpty ? user.nama[0].toUpperCase() : 'U',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700),
                  )
                : null,
          ),
          const SizedBox(height: 12),
          Text(
            user.nama,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              user.isPolisi ? 'Anggota Polisi' : 'Masyarakat',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final UserModel user;
  const _InfoCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Informasi Akun',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _Row(Icons.person_outline, 'Nama', user.nama),
            _Row(Icons.email_outlined, 'Email', user.email),
            _Row(Icons.phone_outlined, 'Telepon', user.phone),
            _Row(Icons.badge_outlined, 'NIK', user.nik),
            if (user.isPolisi) ...[
              const Divider(height: 20),
              const Text('Data Kepolisian',
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              if (user.nrp != null) _Row(Icons.numbers, 'NRP', user.nrp!),
              if (user.pangkat != null)
                _Row(Icons.military_tech_outlined, 'Pangkat', user.pangkat!),
              if (user.satuan != null)
                _Row(Icons.business_outlined, 'Satuan', user.satuan!),
            ],
            _Row(Icons.calendar_today_outlined, 'Bergabung',
                Helpers.formatDate(user.createdAt)),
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
          Icon(icon, size: 17, color: AppColors.primary),
          const SizedBox(width: 10),
          SizedBox(
            width: 80,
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

class _MenuCard extends StatelessWidget {
  final BuildContext context;
  const _MenuCard({required this.context});

  @override
  Widget build(BuildContext outerCtx) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.notifications_outlined,
            label: 'Notifikasi',
            onTap: () {},
          ),
          const Divider(height: 1, indent: 52),
          _MenuItem(
            icon: Icons.lock_outline,
            label: 'Ubah Kata Sandi',
            onTap: () {},
          ),
          const Divider(height: 1, indent: 52),
          _MenuItem(
            icon: Icons.help_outline_rounded,
            label: 'Bantuan & FAQ',
            onTap: () {},
          ),
          const Divider(height: 1, indent: 52),
          _MenuItem(
            icon: Icons.logout_rounded,
            label: 'Keluar',
            color: AppColors.error,
            onTap: () async {
              final confirm = await showDialog<bool>(
                context: outerCtx,
                builder: (_) => AlertDialog(
                  title: const Text('Konfirmasi Keluar'),
                  content: const Text('Apakah Anda yakin ingin keluar?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(outerCtx, false),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(outerCtx, true),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error),
                      child: const Text('Keluar'),
                    ),
                  ],
                ),
              );
              if (confirm == true && outerCtx.mounted) {
                await outerCtx.read<AuthProvider>().logout();
                if (outerCtx.mounted) {
                  Navigator.of(outerCtx).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color, size: 22),
      title: Text(label, style: TextStyle(color: color, fontSize: 14)),
      trailing: color == AppColors.textPrimary
          ? const Icon(Icons.chevron_right, color: AppColors.textHint)
          : null,
      onTap: onTap,
    );
  }
}
