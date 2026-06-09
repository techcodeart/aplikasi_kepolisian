import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/laporan_provider.dart';
import '../../providers/kasus_provider.dart';
import '../../widgets/stat_card.dart';
import '../laporan/riwayat_laporan_screen.dart';
import '../laporan/buat_laporan_screen.dart';
import '../kasus/kasus_list_screen.dart';
import '../personel/personel_list_screen.dart';
import '../patroli/patroli_map_screen.dart';
import '../profil/profil_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      final laporan = context.read<LaporanProvider>();
      final kasus = context.read<KasusProvider>();
      if (auth.user != null) {
        laporan.listenUserLaporan(auth.user!.uid);
        laporan.loadStatistik();
        if (auth.isPolisi) {
          laporan.listenAllLaporan();
          kasus.listenAllKasus();
        }
      }
    });
  }

  List<Widget> get _screens {
    final isPolisi = context.read<AuthProvider>().isPolisi;
    if (isPolisi) {
      return [
        _DashboardPolisi(onNavigate: (i) => setState(() => _selectedIndex = i)),
        const RiwayatLaporanScreen(),
        const KasusListScreen(),
        const PersonelListScreen(),
        const ProfilScreen(),
      ];
    }
    return [
      _DashboardMasyarakat(
          onNavigate: (i) => setState(() => _selectedIndex = i)),
      const RiwayatLaporanScreen(),
      const PatroliMapScreen(),
      const ProfilScreen(),
    ];
  }

  List<BottomNavigationBarItem> get _navItems {
    final isPolisi = context.read<AuthProvider>().isPolisi;
    if (isPolisi) {
      return const [
        BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: AppStrings.home),
        BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: AppStrings.laporan),
        BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            activeIcon: Icon(Icons.folder),
            label: AppStrings.kasus),
        BottomNavigationBarItem(
            icon: Icon(Icons.badge_outlined),
            activeIcon: Icon(Icons.badge),
            label: AppStrings.personel),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: AppStrings.profil),
      ];
    }
    return const [
      BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: AppStrings.home),
      BottomNavigationBarItem(
          icon: Icon(Icons.description_outlined),
          activeIcon: Icon(Icons.description),
          label: AppStrings.laporan),
      BottomNavigationBarItem(
          icon: Icon(Icons.map_outlined),
          activeIcon: Icon(Icons.map),
          label: AppStrings.patroli),
      BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: AppStrings.profil),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screens = _screens;
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: _navItems,
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const BuatLaporanScreen()),
              ),
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Buat Laporan',
                  style: TextStyle(color: Colors.white)),
            )
          : null,
    );
  }
}

class _DashboardMasyarakat extends StatelessWidget {
  final ValueChanged<int> onNavigate;
  const _DashboardMasyarakat({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final laporanList = context.watch<LaporanProvider>().laporanUser;

    final menunggu = laporanList.where((l) => l.status == 'menunggu').length;
    final diproses = laporanList.where((l) => l.status == 'diproses').length;
    final selesai = laporanList.where((l) => l.status == 'selesai').length;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration:
                    const BoxDecoration(gradient: AppColors.primaryGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.local_police_rounded,
                                color: Colors.white, size: 28),
                            const SizedBox(width: 8),
                            const Text(
                              AppStrings.appName,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18),
                            ),
                            const Spacer(),
                            CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.2),
                              child: Text(
                                user?.nama.isNotEmpty == true
                                    ? user!.nama[0].toUpperCase()
                                    : 'U',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Halo, ${user?.nama.split(' ').first ?? 'Warga'}!',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'Ada yang perlu dilaporkan?',
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuickActions(context),
                  const SizedBox(height: 24),
                  const Text(
                    'Status Laporan Saya',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Menunggu',
                          value: '$menunggu',
                          icon: Icons.hourglass_empty_rounded,
                          color: AppColors.warning,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: StatCard(
                          label: 'Diproses',
                          value: '$diproses',
                          icon: Icons.sync_rounded,
                          color: AppColors.primaryLight,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: StatCard(
                          label: 'Selesai',
                          value: '$selesai',
                          icon: Icons.check_circle_outline_rounded,
                          color: AppColors.success,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildKontakDarurat(),
                  const SizedBox(height: 24),
                  _buildPengumuman(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      (
        icon: Icons.report_problem_outlined,
        label: 'Buat\nLaporan',
        color: AppColors.accent,
        onTap: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const BuatLaporanScreen()))
      ),
      (
        icon: Icons.map_outlined,
        label: 'Patroli\nArea',
        color: AppColors.primary,
        onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PatroliMapScreen()))
      ),
      (
        icon: Icons.contact_phone_outlined,
        label: 'Kontak\nDarurat',
        color: AppColors.success,
        onTap: () {}
      ),
      (
        icon: Icons.history_rounded,
        label: 'Riwayat\nLaporan',
        color: AppColors.warning,
        onTap: () {}
      ),
    ];
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: actions
          .map((a) => GestureDetector(
                onTap: a.onTap,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: a.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(a.icon, color: a.color, size: 26),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      a.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.textSecondary,
                          height: 1.3),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _buildKontakDarurat() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.accentGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child:
                const Icon(Icons.phone_in_talk_rounded, color: Colors.white),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kontak Darurat',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15),
                ),
                SizedBox(height: 4),
                Text(
                  'Polisi: 110   Ambulans: 119   Pemadam: 113',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPengumuman() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pengumuman',
          style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary),
        ),
        const SizedBox(height: 12),
        _PengumumanItem(
          judul: 'Razia Gabungan Dilaksanakan',
          isi: 'Razia gabungan akan dilaksanakan pada area pusat kota...',
          tanggal: '08 Jun 2026',
          icon: Icons.campaign_outlined,
        ),
        _PengumumanItem(
          judul: 'Layanan SIM Online Tersedia',
          isi: 'Perpanjangan SIM kini dapat dilakukan secara online...',
          tanggal: '05 Jun 2026',
          icon: Icons.info_outline_rounded,
        ),
      ],
    );
  }
}

class _PengumumanItem extends StatelessWidget {
  final String judul;
  final String isi;
  final String tanggal;
  final IconData icon;

  const _PengumumanItem({
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 2),
                Text(isi,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 4),
                Text(tanggal,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textHint)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardPolisi extends StatelessWidget {
  final ValueChanged<int> onNavigate;
  const _DashboardPolisi({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final statistik = context.watch<LaporanProvider>().statistik;
    final kasus = context.watch<KasusProvider>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150,
            pinned: true,
            title: const Text(AppStrings.appName),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration:
                    const BoxDecoration(gradient: AppColors.primaryGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.local_police_rounded,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                user?.pangkat ?? 'Anggota Polisi',
                                style: TextStyle(
                                    color:
                                        Colors.white.withValues(alpha: 0.8),
                                    fontSize: 12),
                              ),
                              Text(
                                user?.nama ?? '',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                user?.satuan ?? '',
                                style: TextStyle(
                                    color:
                                        Colors.white.withValues(alpha: 0.8),
                                    fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Statistik Laporan',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Total Laporan',
                          value: '${statistik['total'] ?? 0}',
                          icon: Icons.description_outlined,
                          color: AppColors.primary,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: StatCard(
                          label: 'Menunggu',
                          value: '${statistik['menunggu'] ?? 0}',
                          icon: Icons.hourglass_empty_rounded,
                          color: AppColors.warning,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Diproses',
                          value: '${statistik['diproses'] ?? 0}',
                          icon: Icons.sync_rounded,
                          color: AppColors.primaryLight,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: StatCard(
                          label: 'Selesai',
                          value: '${statistik['selesai'] ?? 0}',
                          icon: Icons.check_circle_outline_rounded,
                          color: AppColors.success,
                          onTap: () => onNavigate(1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Manajemen Kasus',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Kasus Baru',
                          value: '${kasus.totalBaru}',
                          icon: Icons.folder_special_outlined,
                          color: AppColors.accent,
                          onTap: () => onNavigate(2),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: StatCard(
                          label: 'Kasus Aktif',
                          value: '${kasus.totalAktif}',
                          icon: Icons.folder_open_outlined,
                          color: AppColors.warning,
                          onTap: () => onNavigate(2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
