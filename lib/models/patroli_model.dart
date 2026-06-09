class PatroliModel {
  final String id;
  final String petugasId;
  final String namaPetugas;
  final double lat;
  final double lng;
  final String area;
  final String status; // 'aktif' | 'selesai'
  final DateTime waktu;

  const PatroliModel({
    required this.id,
    required this.petugasId,
    required this.namaPetugas,
    required this.lat,
    required this.lng,
    required this.area,
    required this.status,
    required this.waktu,
  });
}
