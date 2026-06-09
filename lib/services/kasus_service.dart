import '../data/dummy_database.dart';
import '../models/kasus_model.dart';
import '../core/utils/helpers.dart';

class KasusService {
  final _db = DummyDatabase.instance;

  Stream<List<KasusModel>> getAllKasus() => _db.getAllKasus();

  Future<String> createKasus({
    required String jenisKasus,
    required String deskripsi,
    required String petugasId,
    required String namaPetugas,
    required String lokasi,
    required DateTime tanggalKejadian,
    String? laporanId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return _db.addKasus(KasusModel(
      id: '',
      nomorKasus: Helpers.generateNomorKasus(),
      jenisKasus: jenisKasus,
      deskripsi: deskripsi,
      status: 'baru',
      petugasId: petugasId,
      namaPetugas: namaPetugas,
      lokasi: lokasi,
      tanggalKejadian: tanggalKejadian,
      createdAt: DateTime.now(),
      laporanId: laporanId,
      keterangan: null,
      buktiUrls: [],
    ));
  }

  Future<void> updateStatusKasus({
    required String kasusId,
    required String status,
    String? keterangan,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _db.updateKasus(kasusId, status, keterangan);
  }

  Future<KasusModel?> getKasusById(String id) async {
    final list = await _db.getAllKasus().first;
    return list.where((k) => k.id == id).firstOrNull;
  }
}
