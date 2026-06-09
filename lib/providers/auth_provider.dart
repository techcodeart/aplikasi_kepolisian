import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  bool get isPolisi => _user?.isPolisi ?? false;

  void _setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  void _setError(String? val) {
    _error = val;
    notifyListeners();
  }

  Future<void> checkAuth() async {
    final current = _authService.currentUser;
    if (current != null) {
      _user = current;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _setError(null);
    try {
      _user = await _authService.login(email, password);
      _setLoading(false);
      return true;
    } on Exception catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<bool> register({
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
    _setLoading(true);
    _setError(null);
    try {
      _user = await _authService.register(
        nama: nama,
        email: email,
        password: password,
        phone: phone,
        nik: nik,
        role: role,
        jabatan: jabatan,
        pangkat: pangkat,
        nrp: nrp,
        satuan: satuan,
      );
      _setLoading(false);
      return true;
    } on Exception catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    if (_user == null) return;
    await _authService.updateProfile(_user!.uid, data);
    notifyListeners();
  }
}
