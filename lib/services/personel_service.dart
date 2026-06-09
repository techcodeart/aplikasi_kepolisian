import '../data/dummy_database.dart';
import '../models/personel_model.dart';

class PersonelService {
  final _db = DummyDatabase.instance;

  Stream<List<PersonelModel>> getAllPersonel() => _db.getAllPersonel();

  Future<PersonelModel?> getPersonelById(String id) async {
    final list = await _db.getAllPersonel().first;
    return list.where((p) => p.id == id).firstOrNull;
  }

  Future<void> updateStatus(String id, String status) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _db.updatePersonelStatus(id, status);
  }

  Future<List<PersonelModel>> searchPersonel(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _db.searchPersonel(query);
  }
}
