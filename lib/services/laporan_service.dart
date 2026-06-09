import 'dart:io';
import '../data/dummy_database.dart';
import '../models/laporan_model.dart';

class LaporanService {
  final _db = DummyDatabase.instance;

  Stream<List<LaporanModel>> getLaporanByUser(String userId) =>
      _db.getLaporanByUser(userId);

  Stream<List<LaporanModel>> getAllLaporan() => _db.getAllLaporan();

  Future<String> submitLaporan({
    required String userId,
    required String namaPelapor,
    required String phonePelapor,
    required String jenisKejadian,
    required String deskripsi,
    required String lokasi,
    double? lat,
    double? lng,
    List<File>? fotoFiles, // ignored in dummy — no storage
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _db.addLaporan(LaporanModel(
      id: '',
      userId: userId,
      namaPelapor: namaPelapor,
      phonePelapor: phonePelapor,
      jenisKejadian: jenisKejadian,
      deskripsi: deskripsi,
      lokasi: lokasi,
      lat: lat,
      lng: lng,
      status: 'menunggu',
      fotoUrls: [],
      tanggal: DateTime.now(),
    ));
  }

  Future<void> updateStatus({
    required String laporanId,
    required String status,
    String? petugasId,
    String? namaPetugas,
    String? catatan,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _db.updateLaporan(
      laporanId,
      status: status,
      petugasId: petugasId,
      namaPetugas: namaPetugas,
      catatan: catatan,
    );
  }

  Future<LaporanModel?> getLaporanById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _db.getAllLaporan().first.then(
          (list) => list.where((l) => l.id == id).firstOrNull,
        );
  }

  Future<Map<String, int>> getStatistik() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _db.getStatistikLaporan();
  }
}
