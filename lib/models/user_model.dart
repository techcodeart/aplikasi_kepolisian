class UserModel {
  final String uid;
  final String nama;
  final String email;
  final String phone;
  final String nik;
  final String role; // 'masyarakat' | 'polisi'
  final String? jabatan;
  final String? pangkat;
  final String? nrp;
  final String? satuan;
  final String? photoUrl;
  final DateTime createdAt;

  const UserModel({
    required this.uid,
    required this.nama,
    required this.email,
    required this.phone,
    required this.nik,
    required this.role,
    this.jabatan,
    this.pangkat,
    this.nrp,
    this.satuan,
    this.photoUrl,
    required this.createdAt,
  });

  bool get isPolisi => role == 'polisi';

  UserModel copyWith({
    String? nama,
    String? phone,
    String? jabatan,
    String? pangkat,
    String? nrp,
    String? satuan,
    String? photoUrl,
  }) {
    return UserModel(
      uid: uid,
      nama: nama ?? this.nama,
      email: email,
      phone: phone ?? this.phone,
      nik: nik,
      role: role,
      jabatan: jabatan ?? this.jabatan,
      pangkat: pangkat ?? this.pangkat,
      nrp: nrp ?? this.nrp,
      satuan: satuan ?? this.satuan,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt,
    );
  }
}
