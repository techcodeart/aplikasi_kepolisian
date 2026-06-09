class KasusModel {
  final String id;
  final String nomorKasus;
  final String jenisKasus;
  final String deskripsi;
  final String status; // 'baru' | 'investigasi' | 'penangkapan' | 'sidang' | 'selesai'
  final String petugasId;
  final String namaPetugas;
  final String lokasi;
  final DateTime tanggalKejadian;
  final DateTime createdAt;
  final DateTime? tanggalSelesai;
  final String? laporanId;
  final String? keterangan;
  final List<String> buktiUrls;

  const KasusModel({
    required this.id,
    required this.nomorKasus,
    required this.jenisKasus,
    required this.deskripsi,
    required this.status,
    required this.petugasId,
    required this.namaPetugas,
    required this.lokasi,
    required this.tanggalKejadian,
    required this.createdAt,
    this.tanggalSelesai,
    this.laporanId,
    this.keterangan,
    required this.buktiUrls,
  });
}
