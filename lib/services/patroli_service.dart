import '../data/dummy_database.dart';
import '../models/patroli_model.dart';

class PatroliService {
  final _db = DummyDatabase.instance;

  Stream<List<PatroliModel>> getPatroliAktif() => _db.getPatroliAktif();

  Future<void> updateLokasi({
    required String petugasId,
    required String namaPetugas,
    required double lat,
    required double lng,
    required String area,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _db.updatePatroli(
      petugasId: petugasId,
      namaPetugas: namaPetugas,
      lat: lat,
      lng: lng,
      area: area,
    );
  }

  Future<void> selesaiPatroli(String petugasId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _db.selesaiPatroli(petugasId);
  }
}
