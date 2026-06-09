import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/laporan_provider.dart';
import '../../models/laporan_model.dart';
import '../../widgets/laporan_card.dart';
import 'detail_laporan_screen.dart';

class RiwayatLaporanScreen extends StatefulWidget {
  const RiwayatLaporanScreen({super.key});

  @override
  State<RiwayatLaporanScreen> createState() => _RiwayatLaporanScreenState();
}

class _RiwayatLaporanScreenState extends State<RiwayatLaporanScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<LaporanModel> _filter(List<LaporanModel> list, String status) {
    if (status == 'semua') return list;
    return list.where((l) => l.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isPolisi = auth.isPolisi;
    final allList = isPolisi
        ? context.watch<LaporanProvider>().semuaLaporan
        : context.watch<LaporanProvider>().laporanUser;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(isPolisi ? 'Semua Laporan' : AppStrings.riwayatLaporan),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: AppColors.secondary,
          tabs: const [
            Tab(text: 'Semua'),
            Tab(text: 'Menunggu'),
            Tab(text: 'Diproses'),
            Tab(text: 'Selesai'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _LaporanList(
              items: _filter(allList, 'semua'),
              isPolisi: isPolisi),
          _LaporanList(
              items: _filter(allList, 'menunggu'),
              isPolisi: isPolisi),
          _LaporanList(
              items: _filter(allList, 'diproses'),
              isPolisi: isPolisi),
          _LaporanList(
              items: _filter(allList, 'selesai'),
              isPolisi: isPolisi),
        ],
      ),
    );
  }
}

class _LaporanList extends StatelessWidget {
  final List<LaporanModel> items;
  final bool isPolisi;

  const _LaporanList({required this.items, required this.isPolisi});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.description_outlined,
                size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            const Text('Tidak ada laporan',
                style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      itemBuilder: (_, i) => LaporanCard(
        laporan: items[i],
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => DetailLaporanScreen(laporan: items[i]),
        )),
      ),
    );
  }
}
