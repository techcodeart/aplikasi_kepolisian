class LaporanModel {
  final String id;
  final String userId;
  final String namaPelapor;
  final String phonePelapor;
  final String jenisKejadian;
  final String deskripsi;
  final String lokasi;
  final double? lat;
  final double? lng;
  final String status; // 'menunggu' | 'diproses' | 'selesai' | 'ditolak'
  final List<String> fotoUrls;
  final DateTime tanggal;
  final String? petugasId;
  final String? namaPetugas;
  final String? catatan;
  final DateTime? updatedAt;

  const LaporanModel({
    required this.id,
    required this.userId,
    required this.namaPelapor,
    required this.phonePelapor,
    required this.jenisKejadian,
    required this.deskripsi,
    required this.lokasi,
    this.lat,
    this.lng,
    required this.status,
    required this.fotoUrls,
    required this.tanggal,
    this.petugasId,
    this.namaPetugas,
    this.catatan,
    this.updatedAt,
  });

  LaporanModel copyWith({
    String? status,
    String? petugasId,
    String? namaPetugas,
    String? catatan,
    DateTime? updatedAt,
  }) {
    return LaporanModel(
      id: id,
      userId: userId,
      namaPelapor: namaPelapor,
      phonePelapor: phonePelapor,
      jenisKejadian: jenisKejadian,
      deskripsi: deskripsi,
      lokasi: lokasi,
      lat: lat,
      lng: lng,
      status: status ?? this.status,
      fotoUrls: fotoUrls,
      tanggal: tanggal,
      petugasId: petugasId ?? this.petugasId,
      namaPetugas: namaPetugas ?? this.namaPetugas,
      catatan: catatan ?? this.catatan,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
