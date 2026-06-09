class AppStrings {
  static const String appName = 'POLRI App';
  static const String appSubtitle = 'Sistem Informasi Kepolisian';

  // Auth
  static const String login = 'Masuk';
  static const String register = 'Daftar';
  static const String logout = 'Keluar';
  static const String email = 'Email';
  static const String password = 'Kata Sandi';
  static const String confirmPassword = 'Konfirmasi Kata Sandi';
  static const String name = 'Nama Lengkap';
  static const String phone = 'Nomor Telepon';
  static const String nik = 'NIK';
  static const String forgotPassword = 'Lupa Kata Sandi?';

  // Navigation
  static const String home = 'Beranda';
  static const String laporan = 'Laporan';
  static const String kasus = 'Kasus';
  static const String personel = 'Personel';
  static const String patroli = 'Patroli';
  static const String profil = 'Profil';

  // Laporan
  static const String buatLaporan = 'Buat Laporan';
  static const String riwayatLaporan = 'Riwayat Laporan';
  static const String detailLaporan = 'Detail Laporan';
  static const String jenisKejadian = 'Jenis Kejadian';
  static const String deskripsi = 'Deskripsi Kejadian';
  static const String lokasi = 'Lokasi Kejadian';
  static const String uploadFoto = 'Upload Foto';
  static const String kirimLaporan = 'Kirim Laporan';

  // Status
  static const String menunggu = 'Menunggu';
  static const String diproses = 'Diproses';
  static const String selesai = 'Selesai';
  static const String ditolak = 'Ditolak';

  // Jenis kejadian
  static const List<String> jenisKejadianList = [
    'Pencurian',
    'Perampokan',
    'Kecelakaan Lalu Lintas',
    'Penganiayaan',
    'Penipuan',
    'Narkoba',
    'Gangguan Ketertiban',
    'Kebakaran',
    'Kehilangan Dokumen',
    'Lainnya',
  ];

  // Pangkat polisi
  static const List<String> pangkatList = [
    'Bhayangkara Dua',
    'Bhayangkara Satu',
    'Bhayangkara Kepala',
    'Ajun Brigadir Polisi',
    'Brigadir Polisi',
    'Brigadir Polisi Satu',
    'Brigadir Polisi Kepala',
    'Ajun Inspektur Polisi Dua',
    'Ajun Inspektur Polisi Satu',
    'Inspektur Polisi Dua',
    'Inspektur Polisi Satu',
    'Ajun Komisaris Polisi',
    'Komisaris Polisi',
    'Ajun Komisaris Besar Polisi',
    'Komisaris Besar Polisi',
    'Brigadir Jenderal Polisi',
    'Inspektur Jenderal Polisi',
    'Komisaris Jenderal Polisi',
    'Jenderal Polisi',
  ];

  // Messages
  static const String successLaporan = 'Laporan berhasil dikirim!';
  static const String errorRequired = 'Field ini wajib diisi';
  static const String errorEmailFormat = 'Format email tidak valid';
  static const String errorPasswordLength = 'Password minimal 6 karakter';
}
