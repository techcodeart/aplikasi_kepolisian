import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/kasus_provider.dart';
import '../../models/kasus_model.dart';
import '../../widgets/kasus_card.dart';
import 'kasus_detail_screen.dart';
import 'buat_kasus_screen.dart';

class KasusListScreen extends StatefulWidget {
  const KasusListScreen({super.key});

  @override
  State<KasusListScreen> createState() => _KasusListScreenState();
}

class _KasusListScreenState extends State<KasusListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<KasusModel> _filter(List<KasusModel> list, String status) {
    if (status == 'semua') return list;
    return list.where((k) => k.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isPolisi = context.watch<AuthProvider>().isPolisi;
    final allKasus = context.watch<KasusProvider>().semuaKasus;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppStrings.kasus),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: AppColors.secondary,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Semua'),
            Tab(text: 'Baru'),
            Tab(text: 'Investigasi'),
            Tab(text: 'Penangkapan'),
            Tab(text: 'Selesai'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _KasusList(items: _filter(allKasus, 'semua')),
          _KasusList(items: _filter(allKasus, 'baru')),
          _KasusList(items: _filter(allKasus, 'investigasi')),
          _KasusList(items: _filter(allKasus, 'penangkapan')),
          _KasusList(items: _filter(allKasus, 'selesai')),
        ],
      ),
      floatingActionButton: isPolisi
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const BuatKasusScreen()),
              ),
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Buat Kasus',
                  style: TextStyle(color: Colors.white)),
            )
          : null,
    );
  }
}

class _KasusList extends StatelessWidget {
  final List<KasusModel> items;
  const _KasusList({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open_outlined,
                size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            const Text('Tidak ada kasus',
                style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      itemBuilder: (_, i) => KasusCard(
        kasus: items[i],
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => KasusDetailScreen(kasus: items[i]),
        )),
      ),
    );
  }
}
