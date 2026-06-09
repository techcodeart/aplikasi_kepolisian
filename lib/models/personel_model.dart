class PersonelModel {
  final String id;
  final String nrp;
  final String nama;
  final String pangkat;
  final String jabatan;
  final String satuan;
  final String status; // 'aktif' | 'cuti' | 'tugas_luar'
  final String phone;
  final String email;
  final String? photoUrl;
  final DateTime? tanggalMasuk;

  const PersonelModel({
    required this.id,
    required this.nrp,
    required this.nama,
    required this.pangkat,
    required this.jabatan,
    required this.satuan,
    required this.status,
    required this.phone,
    required this.email,
    this.photoUrl,
    this.tanggalMasuk,
  });
}
