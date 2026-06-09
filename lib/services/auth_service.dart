import '../data/dummy_database.dart';
import '../models/user_model.dart';

class AuthService {
  final _db = DummyDatabase.instance;

  UserModel? get currentUser => _db.currentUser;

  Future<UserModel?> getUserData(String uid) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (_db.currentUser?.uid == uid) return _db.currentUser;
    return _db.users.where((u) => u.uid == uid).firstOrNull;
  }

  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 900));
    if (password.length < 6) {
      throw Exception('Kata sandi minimal 6 karakter');
    }
    final user = _db.users.where(
      (u) => u.email.toLowerCase() == email.toLowerCase().trim(),
    ).firstOrNull;
    if (user == null) throw Exception('Email tidak terdaftar');
    _db.setCurrentUser(user);
    return user;
  }

  Future<UserModel> register({
    required String nama,
    required String email,
    required String password,
    required String phone,
    required String nik,
    required String role,
    String? jabatan,
    String? pangkat,
    String? nrp,
    String? satuan,
  }) async {
    await Future.delayed(const Duration(milliseconds: 900));
    final alreadyExists = _db.users.any(
      (u) => u.email.toLowerCase() == email.toLowerCase().trim(),
    );
    if (alreadyExists) throw Exception('Email sudah terdaftar');

    final newUser = UserModel(
      uid: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      nama: nama,
      email: email.trim(),
      phone: phone,
      nik: nik,
      role: role,
      jabatan: jabatan,
      pangkat: pangkat,
      nrp: nrp,
      satuan: satuan,
      createdAt: DateTime.now(),
    );
    _db.users.add(newUser);
    _db.setCurrentUser(newUser);
    return newUser;
  }

  Future<void> logout() async {
    _db.setCurrentUser(null);
  }

  Future<void> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
