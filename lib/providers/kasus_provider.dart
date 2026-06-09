import 'package:flutter/material.dart';
import '../models/kasus_model.dart';
import '../services/kasus_service.dart';

class KasusProvider extends ChangeNotifier {
  final KasusService _service = KasusService();

  List<KasusModel> _semuaKasus = [];
  bool _isLoading = false;
  String? _error;

  List<KasusModel> get semuaKasus => _semuaKasus;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get totalBaru =>
      _semuaKasus.where((k) => k.status == 'baru').length;
  int get totalAktif =>
      _semuaKasus.where((k) => k.status != 'selesai').length;

  void listenAllKasus() {
    _service.getAllKasus().listen((data) {
      _semuaKasus = data;
      notifyListeners();
    });
  }

  Future<bool> createKasus({
    required String jenisKasus,
    required String deskripsi,
    required String petugasId,
    required String namaPetugas,
    required String lokasi,
    required DateTime tanggalKejadian,
    String? laporanId,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _service.createKasus(
        jenisKasus: jenisKasus,
        deskripsi: deskripsi,
        petugasId: petugasId,
        namaPetugas: namaPetugas,
        lokasi: lokasi,
        tanggalKejadian: tanggalKejadian,
        laporanId: laporanId,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } on Exception catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateStatus(
      String kasusId, String status, String? keterangan) async {
    try {
      await _service.updateStatusKasus(
        kasusId: kasusId,
        status: status,
        keterangan: keterangan,
      );
      return true;
    } on Exception catch (_) {
      return false;
    }
  }
}
