import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../models/patroli_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/patroli_service.dart';

class PatroliMapScreen extends StatefulWidget {
  const PatroliMapScreen({super.key});

  @override
  State<PatroliMapScreen> createState() => _PatroliMapScreenState();
}

class _PatroliMapScreenState extends State<PatroliMapScreen> {
  final PatroliService _service = PatroliService();
  final MapController _mapController = MapController();

  // Default: Jakarta
  static const LatLng _defaultCenter = LatLng(-6.2088, 106.8456);
  LatLng _center = _defaultCenter;
  bool _loadingLokasi = false;
  bool _patroliAktif = false;

  Future<void> _dapatkanLokasi() async {
    setState(() => _loadingLokasi = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings:
            const LocationSettings(accuracy: LocationAccuracy.high),
      );
      final loc = LatLng(pos.latitude, pos.longitude);
      setState(() => _center = loc);
      _mapController.move(loc, 14);
    } catch (_) {
    } finally {
      if (mounted) setState(() => _loadingLokasi = false);
    }
  }

  Future<void> _togglePatroli() async {
    final auth = context.read<AuthProvider>();
    if (!auth.isPolisi) return;
    if (_patroliAktif) {
      await _service.selesaiPatroli(auth.user!.uid);
      setState(() => _patroliAktif = false);
      if (mounted) Helpers.showSnackBar(context, 'Patroli selesai');
    } else {
      await _dapatkanLokasi();
      await _service.updateLokasi(
        petugasId: auth.user!.uid,
        namaPetugas: auth.user!.nama,
        lat: _center.latitude,
        lng: _center.longitude,
        area: 'Area Patroli',
      );
      setState(() => _patroliAktif = true);
      if (mounted) Helpers.showSnackBar(context, 'Patroli dimulai');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPolisi = context.watch<AuthProvider>().isPolisi;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppStrings.patroli),
        actions: [
          IconButton(
            icon: _loadingLokasi
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2))
                : const Icon(Icons.my_location_rounded),
            onPressed: _dapatkanLokasi,
          ),
        ],
      ),
      body: Stack(
        children: [
          StreamBuilder<List<PatroliModel>>(
            stream: _service.getPatroliAktif(),
            builder: (ctx, snap) {
              final patroli = snap.data ?? [];
              return FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _center,
                  initialZoom: 13,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.polri.aplikasi_kepolisian',
                  ),
                  MarkerLayer(
                    markers: patroli
                        .map((p) => Marker(
                              point: LatLng(p.lat, p.lng),
                              width: 80,
                              height: 80,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      p.namaPetugas.split(' ').first,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 9),
                                    ),
                                  ),
                                  const Icon(Icons.local_police_rounded,
                                      color: AppColors.primary, size: 32),
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                ],
              );
            },
          ),
          if (isPolisi)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: ElevatedButton.icon(
                onPressed: _togglePatroli,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _patroliAktif ? AppColors.error : AppColors.success,
                  minimumSize: const Size.fromHeight(50),
                ),
                icon: Icon(
                    _patroliAktif
                        ? Icons.stop_circle_outlined
                        : Icons.play_circle_outline_rounded,
                    color: Colors.white),
                label: Text(
                  _patroliAktif ? 'Selesai Patroli' : 'Mulai Patroli',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          Positioned(
            bottom: isPolisi ? 76 : 16,
            right: 16,
            child: FloatingActionButton.small(
              onPressed: _dapatkanLokasi,
              backgroundColor: Colors.white,
              child: const Icon(Icons.gps_fixed, color: AppColors.primary),
            ),
          ),
          Positioned(
            top: 8,
            left: 8,
            right: 8,
            child: StreamBuilder<List<PatroliModel>>(
              stream: _service.getPatroliAktif(),
              builder: (_, snap) {
                final count = snap.data?.length ?? 0;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.local_police_rounded,
                            color: AppColors.primary, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          '$count Petugas sedang berpatroli',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: AppColors.textPrimary),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
