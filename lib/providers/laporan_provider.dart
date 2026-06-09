import 'dart:io';
import 'package:flutter/material.dart';
import '../models/laporan_model.dart';
import '../services/laporan_service.dart';

class LaporanProvider extends ChangeNotifier {
  final LaporanService _service = LaporanService();

  List<LaporanModel> _laporanUser = [];
  List<LaporanModel> _semuaLaporan = [];
  Map<String, int> _statistik = {};
  bool _isLoading = false;
  String? _error;

  List<LaporanModel> get laporanUser => _laporanUser;
  List<LaporanModel> get semuaLaporan => _semuaLaporan;
  Map<String, int> get statistik => _statistik;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void listenUserLaporan(String userId) {
    _service.getLaporanByUser(userId).listen((data) {
      _laporanUser = data;
      notifyListeners();
    });
  }

  void listenAllLaporan() {
    _service.getAllLaporan().listen((data) {
      _semuaLaporan = data;
      notifyListeners();
    });
  }

  Future<void> loadStatistik() async {
    _statistik = await _service.getStatistik();
    notifyListeners();
  }

  Future<bool> submitLaporan({
    required String userId,
    required String namaPelapor,
    required String phonePelapor,
    required String jenisKejadian,
    required String deskripsi,
    required String lokasi,
    double? lat,
    double? lng,
    List<File>? fotoFiles,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _service.submitLaporan(
        userId: userId,
        namaPelapor: namaPelapor,
        phonePelapor: phonePelapor,
        jenisKejadian: jenisKejadian,
        deskripsi: deskripsi,
        lokasi: lokasi,
        lat: lat,
        lng: lng,
        fotoFiles: fotoFiles,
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

  Future<bool> updateStatus({
    required String laporanId,
    required String status,
    String? petugasId,
    String? namaPetugas,
    String? catatan,
  }) async {
    try {
      await _service.updateStatus(
        laporanId: laporanId,
        status: status,
        petugasId: petugasId,
        namaPetugas: namaPetugas,
        catatan: catatan,
      );
      return true;
    } on Exception catch (_) {
      return false;
    }
  }
}
