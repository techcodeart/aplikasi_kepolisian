import 'dart:async';
import '../models/user_model.dart';
import '../models/laporan_model.dart';
import '../models/kasus_model.dart';
import '../models/personel_model.dart';
import '../models/patroli_model.dart';

class DummyDatabase {
  static final DummyDatabase instance = DummyDatabase._internal();
  DummyDatabase._internal();

  // ================================================================
  // AUTH
  // ================================================================

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  void setCurrentUser(UserModel? user) => _currentUser = user;

  final List<UserModel> users = [
    UserModel(
      uid: 'usr_budi',
      nama: 'Budi Santoso',
      email: 'user@polri.go.id',
      phone: '081234567890',
      nik: '3201234567890001',
      role: 'masyarakat',
      createdAt: DateTime(2025, 1, 15),
    ),
    UserModel(
      uid: 'usr_ahmad',
      nama: 'Ahmad Ridwan',
      email: 'polisi@polri.go.id',
      phone: '081298765432',
      nik: '3201987654321001',
      role: 'polisi',
      pangkat: 'Komisaris Besar Polisi',
      jabatan: 'Kapolres Jakarta Pusat',
      nrp: '72110123',
      satuan: 'Polres Jakarta Pusat',
      createdAt: DateTime(2010, 8, 17),
    ),
  ];

  // ================================================================
  // PERSONEL (8 anggota)
  // ================================================================

  final List<PersonelModel> _personel = [
    PersonelModel(
      id: 'usr_ahmad',
      nrp: '72110123',
      nama: 'Ahmad Ridwan',
      pangkat: 'Komisaris Besar Polisi',
      jabatan: 'Kapolres Jakarta Pusat',
      satuan: 'Polres Jakarta Pusat',
      status: 'aktif',
      phone: '081298765432',
      email: 'polisi@polri.go.id',
      tanggalMasuk: DateTime(2010, 8, 17),
    ),
    PersonelModel(
      id: 'per_001',
      nrp: '90010101',
      nama: 'Ahmad Fauzi',
      pangkat: 'Bhayangkara Dua',
      jabatan: 'Anggota Patroli',
      satuan: 'Polsek Gambir',
      status: 'aktif',
      phone: '081200000001',
      email: 'fauzi@polri.go.id',
      tanggalMasuk: DateTime(2022, 3, 1),
    ),
    PersonelModel(
      id: 'per_002',
      nrp: '80050312',
      nama: 'Hendra Prasetyo',
      pangkat: 'Ajun Komisaris Polisi',
      jabatan: 'Kapolsek Menteng',
      satuan: 'Polsek Menteng',
      status: 'cuti',
      phone: '081200000002',
      email: 'hendra.p@polri.go.id',
      tanggalMasuk: DateTime(2008, 1, 20),
    ),
    PersonelModel(
      id: 'per_003',
      nrp: '88050312',
      nama: 'Siti Rahmawati',
      pangkat: 'Brigadir Polisi Kepala',
      jabatan: 'Anggota Patroli',
      satuan: 'Polsek Jakarta Selatan',
      status: 'aktif',
      phone: '081200000003',
      email: 'siti.r@polri.go.id',
      tanggalMasuk: DateTime(2018, 7, 15),
    ),
    PersonelModel(
      id: 'per_004',
      nrp: '86040201',
      nama: 'Dendi Kurniawan',
      pangkat: 'Ajun Inspektur Polisi Dua',
      jabatan: 'Kanit Reskrim',
      satuan: 'Polres Jakarta Timur',
      status: 'aktif',
      phone: '081200000004',
      email: 'dendi.k@polri.go.id',
      tanggalMasuk: DateTime(2016, 4, 10),
    ),
    PersonelModel(
      id: 'per_005',
      nrp: '84060901',
      nama: 'Dewi Anggraini',
      pangkat: 'Inspektur Polisi Satu',
      jabatan: 'Penyidik',
      satuan: 'Polda Metro Jaya',
      status: 'aktif',
      phone: '081200000005',
      email: 'dewi.a@polri.go.id',
      tanggalMasuk: DateTime(2012, 9, 5),
    ),
    PersonelModel(
      id: 'per_006',
      nrp: '91070707',
      nama: 'Reza Firmansyah',
      pangkat: 'Brigadir Polisi',
      jabatan: 'Anggota Patroli',
      satuan: 'Polsek Tanah Abang',
      status: 'aktif',
      phone: '081200000006',
      email: 'reza.f@polri.go.id',
      tanggalMasuk: DateTime(2021, 7, 7),
    ),
    PersonelModel(
      id: 'per_007',
      nrp: '93080808',
      nama: 'Sari Dewanti',
      pangkat: 'Bhayangkara Dua',
      jabatan: 'Anggota',
      satuan: 'Polsek Cempaka Putih',
      status: 'tugas_luar',
      phone: '081200000007',
      email: 'sari.d@polri.go.id',
      tanggalMasuk: DateTime(2023, 8, 8),
    ),
  ];

  // ================================================================
  // LAPORAN (6 laporan dari berbagai warga)
  // ================================================================

  final List<LaporanModel> _laporan = [
    LaporanModel(
      id: 'lap_001',
      userId: 'usr_budi',
      namaPelapor: 'Budi Santoso',
      phonePelapor: '081234567890',
      jenisKejadian: 'Pencurian',
      deskripsi:
          'Motor Honda Beat warna putih plat B 1234 XYZ dicuri di depan minimarket '
          'Jl. Sudirman No. 45, Jakarta Pusat. Kejadian sekitar pukul 22.00 WIB. '
          'Pelaku berpakaian jaket hitam, menggunakan motor matic warna merah.',
      lokasi: 'Jl. Sudirman No. 45, Jakarta Pusat',
      lat: -6.2088,
      lng: 106.8196,
      status: 'diproses',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(days: 3)),
      petugasId: 'per_004',
      namaPetugas: 'Dendi Kurniawan',
      catatan:
          'Laporan diterima dan sedang dalam proses investigasi oleh Unit Reskrim. '
          'Rekaman CCTV minimarket sedang dianalisis.',
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    LaporanModel(
      id: 'lap_002',
      userId: 'usr_budi',
      namaPelapor: 'Budi Santoso',
      phonePelapor: '081234567890',
      jenisKejadian: 'Kecelakaan Lalu Lintas',
      deskripsi:
          'Kecelakaan antara motor Honda Vario dan mobil Toyota Avanza di persimpangan '
          'Jl. MH Thamrin - Jl. Wahid Hasyim. Pengendara motor mengalami luka ringan '
          'pada tangan kanan dan lutut. Kendaraan motor mengalami kerusakan bagian depan.',
      lokasi: 'Jl. MH Thamrin, Jakarta Pusat',
      lat: -6.1875,
      lng: 106.8230,
      status: 'selesai',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(days: 10)),
      petugasId: 'per_001',
      namaPetugas: 'Ahmad Fauzi',
      catatan:
          'Laporan telah selesai diproses. Kedua belah pihak telah mencapai '
          'kesepakatan damai. Korban sudah mendapat perawatan medis di RS Cipto.',
      updatedAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    LaporanModel(
      id: 'lap_003',
      userId: 'usr_budi',
      namaPelapor: 'Budi Santoso',
      phonePelapor: '081234567890',
      jenisKejadian: 'Gangguan Ketertiban',
      deskripsi:
          'Sekelompok pemuda sebanyak ±10 orang membuat keributan dan mabuk-mabukan '
          'di depan toko kelontong sekitar Pasar Senen. Kejadian sudah berlangsung '
          'selama 2 jam dan sangat mengganggu aktivitas warga sekitar.',
      lokasi: 'Pasar Senen, Jakarta Pusat',
      lat: -6.1681,
      lng: 106.8447,
      status: 'menunggu',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(hours: 5)),
      updatedAt: null,
    ),
    LaporanModel(
      id: 'lap_004',
      userId: 'usr_rina',
      namaPelapor: 'Rina Marlina',
      phonePelapor: '082345678901',
      jenisKejadian: 'Penipuan',
      deskripsi:
          'Saya tertipu oleh penjual online melalui marketplace dan media sosial '
          'Instagram. Memesan sepatu merek branded senilai Rp 2.500.000 namun barang '
          'tidak dikirim. Penjual menghilang setelah menerima pembayaran via transfer BCA.',
      lokasi: 'Online - Jakarta Timur',
      lat: null,
      lng: null,
      status: 'menunggu',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: null,
    ),
    LaporanModel(
      id: 'lap_005',
      userId: 'usr_doni',
      namaPelapor: 'Doni Prasetya',
      phonePelapor: '083456789012',
      jenisKejadian: 'Kehilangan Dokumen',
      deskripsi:
          'Dompet beserta KTP atas nama Doni Prasetya, SIM A, kartu ATM BRI, '
          'dan uang tunai sekitar Rp 500.000 hilang di Bandara Halim Perdanakusuma '
          'saat menunggu di ruang tunggu Terminal B sekitar pukul 14.30 WIB.',
      lokasi: 'Bandara Halim Perdanakusuma, Jakarta Timur',
      lat: -6.2666,
      lng: 106.8908,
      status: 'ditolak',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(days: 5)),
      petugasId: 'per_004',
      namaPetugas: 'Dendi Kurniawan',
      catatan:
          'Kehilangan dokumen bukan merupakan kewenangan kami. Silakan datang '
          'langsung ke Polsek terdekat untuk membuat Surat Keterangan Tanda Lapor Kehilangan (SKTLK).',
      updatedAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    LaporanModel(
      id: 'lap_006',
      userId: 'usr_budi',
      namaPelapor: 'Budi Santoso',
      phonePelapor: '081234567890',
      jenisKejadian: 'Penganiayaan',
      deskripsi:
          'Saya dipukul oleh dua orang tidak dikenal di dekat area parkir '
          'pusat perbelanjaan Kemang Village, Jl. Kemang Raya. Mengalami memar '
          'di bagian pipi kiri dan lebam di lengan kanan. Kejadian pukul 21.15 WIB.',
      lokasi: 'Jl. Kemang Raya, Jakarta Selatan',
      lat: -6.2607,
      lng: 106.8146,
      status: 'diproses',
      fotoUrls: [],
      tanggal: DateTime.now().subtract(const Duration(days: 2)),
      petugasId: 'per_005',
      namaPetugas: 'Dewi Anggraini',
      catatan:
          'Sedang dilakukan penyelidikan. CCTV area parkir Kemang Village sedang '
          'dalam proses permintaan ke pengelola gedung.',
      updatedAt: DateTime.now().subtract(const Duration(hours: 20)),
    ),
  ];

  // ================================================================
  // KASUS (5 kasus)
  // ================================================================

  final List<KasusModel> _kasus = [
    KasusModel(
      id: 'kas_001',
      nomorKasus: 'POL/2026/01/0042',
      jenisKasus: 'Pencurian',
      deskripsi:
          'Kasus pencurian motor Honda Beat warna putih di wilayah Sudirman. '
          'Pelaku diketahui menggunakan kunci T dan telah beroperasi di beberapa '
          'titik di Jakarta Pusat. Dugaan jaringan pencurian motor terorganisir.',
      status: 'investigasi',
      petugasId: 'per_004',
      namaPetugas: 'Dendi Kurniawan',
      lokasi: 'Jl. Sudirman, Jakarta Pusat',
      tanggalKejadian: DateTime.now().subtract(const Duration(days: 3)),
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      laporanId: 'lap_001',
      keterangan:
          'Sedang mengumpulkan barang bukti dari rekaman CCTV sekitar TKP '
          'dan keterangan saksi mata.',
      buktiUrls: [],
    ),
    KasusModel(
      id: 'kas_002',
      nomorKasus: 'POL/2026/02/0019',
      jenisKasus: 'Penipuan',
      deskripsi:
          'Kasus penipuan bisnis dengan modus investasi bodong berkedok '
          'koperasi simpan pinjam yang merugikan 15 korban dengan total kerugian '
          'mencapai Rp 450.000.000. Pelaku berinisial SR masih dalam pengejaran.',
      status: 'baru',
      petugasId: 'usr_ahmad',
      namaPetugas: 'Ahmad Ridwan',
      lokasi: 'Jakarta Selatan',
      tanggalKejadian: DateTime.now().subtract(const Duration(days: 7)),
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      keterangan: null,
      buktiUrls: [],
    ),
    KasusModel(
      id: 'kas_003',
      nomorKasus: 'POL/2026/03/0008',
      jenisKasus: 'Narkoba',
      deskripsi:
          'Operasi tangkap tangan bandar narkoba yang beroperasi di wilayah '
          'Tanah Abang. Berhasil diamankan barang bukti berupa 2 kg sabu-sabu '
          'dan 5.000 butir ekstasi senilai total Rp 2,8 miliar.',
      status: 'penangkapan',
      petugasId: 'per_006',
      namaPetugas: 'Reza Firmansyah',
      lokasi: 'Tanah Abang, Jakarta Pusat',
      tanggalKejadian: DateTime.now().subtract(const Duration(days: 15)),
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
      keterangan:
          'Tersangka berinisial AS (35 th) telah diamankan dan dititipkan '
          'di Rutan Polda Metro Jaya. Pengembangan kasus masih berlanjut untuk '
          'mengungkap jaringan lebih luas.',
      buktiUrls: [],
    ),
    KasusModel(
      id: 'kas_004',
      nomorKasus: 'POL/2026/04/0033',
      jenisKasus: 'Penganiayaan',
      deskripsi:
          'Kasus penganiayaan di area parkir Kemang Village. Korban laki-laki '
          '28 tahun mengalami luka memar di wajah dan lengan akibat serangan '
          'dua orang tidak dikenal dengan motif dugaan pemalakan.',
      status: 'investigasi',
      petugasId: 'per_005',
      namaPetugas: 'Dewi Anggraini',
      lokasi: 'Jl. Kemang Raya, Jakarta Selatan',
      tanggalKejadian: DateTime.now().subtract(const Duration(days: 2)),
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      laporanId: 'lap_006',
      keterangan:
          'Rekaman CCTV parkiran sedang dalam proses permintaan ke pengelola '
          'gedung. Estimasi pelaku berhasil diidentifikasi dari deskripsi korban.',
      buktiUrls: [],
    ),
    KasusModel(
      id: 'kas_005',
      nomorKasus: 'POL/2025/12/0095',
      jenisKasus: 'Kecelakaan Lalu Lintas',
      deskripsi:
          'Kecelakaan beruntun di Jl. TB Simatupang melibatkan 3 kendaraan: '
          'truk tangki, minibus, dan sedan. Satu orang meninggal dunia dan dua '
          'lainnya luka berat. Penyebab: rem blong pada truk tangki.',
      status: 'selesai',
      petugasId: 'per_001',
      namaPetugas: 'Ahmad Fauzi',
      lokasi: 'Jl. TB Simatupang, Jakarta Selatan',
      tanggalKejadian: DateTime(2025, 12, 20),
      createdAt: DateTime(2025, 12, 20),
      tanggalSelesai: DateTime(2026, 1, 15),
      keterangan:
          'Kasus telah selesai. Pengemudi truk tangki berinisial MW '
          'dinyatakan lalai dan telah dijatuhi hukuman sesuai Pasal 310 UU LLAJ. '
          'Santunan untuk keluarga korban meninggal telah diserahkan.',
      buktiUrls: [],
    ),
  ];

  // ================================================================
  // PATROLI (3 aktif di Jakarta)
  // ================================================================

  final List<PatroliModel> _patroli = [
    PatroliModel(
      id: 'ptr_001',
      petugasId: 'per_001',
      namaPetugas: 'Ahmad Fauzi',
      lat: -6.1744,
      lng: 106.8294,
      area: 'Kawasan Monas - Gambir',
      status: 'aktif',
      waktu: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    PatroliModel(
      id: 'ptr_006',
      petugasId: 'per_006',
      namaPetugas: 'Reza Firmansyah',
      lat: -6.1874,
      lng: 106.8230,
      area: 'Jl. MH Thamrin - Tanah Abang',
      status: 'aktif',
      waktu: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    PatroliModel(
      id: 'ptr_003',
      petugasId: 'per_003',
      namaPetugas: 'Siti Rahmawati',
      lat: -6.1681,
      lng: 106.8447,
      area: 'Area Pasar Senen',
      status: 'aktif',
      waktu: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
  ];

  // ================================================================
  // STREAM CONTROLLERS
  // ================================================================

  final _laporanCtrl = StreamController<List<LaporanModel>>.broadcast();
  final _kasusCtrl = StreamController<List<KasusModel>>.broadcast();
  final _personelCtrl = StreamController<List<PersonelModel>>.broadcast();
  final _patroliCtrl = StreamController<List<PatroliModel>>.broadcast();

  void _notifyLaporan() => _laporanCtrl.add(List.from(_laporan));
  void _notifyKasus() => _kasusCtrl.add(List.from(_kasus));
  void _notifyPersonel() => _personelCtrl.add(List.from(_personel));
  void _notifyPatroli() => _patroliCtrl.add(List.from(_patroli));

  // ================================================================
  // LAPORAN OPERATIONS
  // ================================================================

  Stream<List<LaporanModel>> getAllLaporan() async* {
    yield List.from(_laporan);
    yield* _laporanCtrl.stream;
  }

  Stream<List<LaporanModel>> getLaporanByUser(String userId) async* {
    yield _laporan.where((l) => l.userId == userId).toList();
    await for (final all in _laporanCtrl.stream) {
      yield all.where((l) => l.userId == userId).toList();
    }
  }

  String addLaporan(LaporanModel l) {
    final newId = 'lap_${DateTime.now().millisecondsSinceEpoch}';
    _laporan.insert(
      0,
      LaporanModel(
        id: newId,
        userId: l.userId,
        namaPelapor: l.namaPelapor,
        phonePelapor: l.phonePelapor,
        jenisKejadian: l.jenisKejadian,
        deskripsi: l.deskripsi,
        lokasi: l.lokasi,
        lat: l.lat,
        lng: l.lng,
        status: 'menunggu',
        fotoUrls: [],
        tanggal: DateTime.now(),
      ),
    );
    _notifyLaporan();
    return newId;
  }

  void updateLaporan(
    String id, {
    required String status,
    String? petugasId,
    String? namaPetugas,
    String? catatan,
  }) {
    final idx = _laporan.indexWhere((l) => l.id == id);
    if (idx != -1) {
      _laporan[idx] = _laporan[idx].copyWith(
        status: status,
        petugasId: petugasId,
        namaPetugas: namaPetugas,
        catatan: catatan,
        updatedAt: DateTime.now(),
      );
      _notifyLaporan();
    }
  }

  Map<String, int> getStatistikLaporan() {
    final stats = <String, int>{
      'total': _laporan.length,
      'menunggu': 0,
      'diproses': 0,
      'selesai': 0,
      'ditolak': 0,
    };
    for (final l in _laporan) {
      stats[l.status] = (stats[l.status] ?? 0) + 1;
    }
    return stats;
  }

  // ================================================================
  // KASUS OPERATIONS
  // ================================================================

  Stream<List<KasusModel>> getAllKasus() async* {
    yield List.from(_kasus);
    yield* _kasusCtrl.stream;
  }

  String addKasus(KasusModel k) {
    final newId = 'kas_${DateTime.now().millisecondsSinceEpoch}';
    _kasus.insert(
      0,
      KasusModel(
        id: newId,
        nomorKasus: k.nomorKasus,
        jenisKasus: k.jenisKasus,
        deskripsi: k.deskripsi,
        status: 'baru',
        petugasId: k.petugasId,
        namaPetugas: k.namaPetugas,
        lokasi: k.lokasi,
        tanggalKejadian: k.tanggalKejadian,
        createdAt: DateTime.now(),
        keterangan: k.keterangan,
        buktiUrls: [],
      ),
    );
    _notifyKasus();
    return newId;
  }

  void updateKasus(String id, String status, String? keterangan) {
    final idx = _kasus.indexWhere((k) => k.id == id);
    if (idx != -1) {
      final old = _kasus[idx];
      _kasus[idx] = KasusModel(
        id: old.id,
        nomorKasus: old.nomorKasus,
        jenisKasus: old.jenisKasus,
        deskripsi: old.deskripsi,
        status: status,
        petugasId: old.petugasId,
        namaPetugas: old.namaPetugas,
        lokasi: old.lokasi,
        tanggalKejadian: old.tanggalKejadian,
        createdAt: old.createdAt,
        tanggalSelesai: status == 'selesai' ? DateTime.now() : old.tanggalSelesai,
        laporanId: old.laporanId,
        keterangan: keterangan ?? old.keterangan,
        buktiUrls: old.buktiUrls,
      );
      _notifyKasus();
    }
  }

  // ================================================================
  // PERSONEL OPERATIONS
  // ================================================================

  Stream<List<PersonelModel>> getAllPersonel() async* {
    yield List.from(_personel);
    yield* _personelCtrl.stream;
  }

  List<PersonelModel> searchPersonel(String query) {
    final q = query.toLowerCase();
    return _personel
        .where((p) =>
            p.nama.toLowerCase().contains(q) ||
            p.nrp.toLowerCase().contains(q) ||
            p.jabatan.toLowerCase().contains(q) ||
            p.satuan.toLowerCase().contains(q))
        .toList();
  }

  void updatePersonelStatus(String id, String status) {
    final idx = _personel.indexWhere((p) => p.id == id);
    if (idx != -1) {
      final old = _personel[idx];
      _personel[idx] = PersonelModel(
        id: old.id,
        nrp: old.nrp,
        nama: old.nama,
        pangkat: old.pangkat,
        jabatan: old.jabatan,
        satuan: old.satuan,
        status: status,
        phone: old.phone,
        email: old.email,
        photoUrl: old.photoUrl,
        tanggalMasuk: old.tanggalMasuk,
      );
      _notifyPersonel();
    }
  }

  // ================================================================
  // PATROLI OPERATIONS
  // ================================================================

  Stream<List<PatroliModel>> getPatroliAktif() async* {
    yield _patroli.where((p) => p.status == 'aktif').toList();
    await for (final all in _patroliCtrl.stream) {
      yield all.where((p) => p.status == 'aktif').toList();
    }
  }

  void updatePatroli({
    required String petugasId,
    required String namaPetugas,
    required double lat,
    required double lng,
    required String area,
  }) {
    final idx = _patroli.indexWhere((p) => p.petugasId == petugasId);
    final newPatroli = PatroliModel(
      id: 'ptr_$petugasId',
      petugasId: petugasId,
      namaPetugas: namaPetugas,
      lat: lat,
      lng: lng,
      area: area,
      status: 'aktif',
      waktu: DateTime.now(),
    );
    if (idx != -1) {
      _patroli[idx] = newPatroli;
    } else {
      _patroli.add(newPatroli);
    }
    _notifyPatroli();
  }

  void selesaiPatroli(String petugasId) {
    final idx = _patroli.indexWhere((p) => p.petugasId == petugasId);
    if (idx != -1) {
      final old = _patroli[idx];
      _patroli[idx] = PatroliModel(
        id: old.id,
        petugasId: old.petugasId,
        namaPetugas: old.namaPetugas,
        lat: old.lat,
        lng: old.lng,
        area: old.area,
        status: 'selesai',
        waktu: DateTime.now(),
      );
      _notifyPatroli();
    }
  }
}
